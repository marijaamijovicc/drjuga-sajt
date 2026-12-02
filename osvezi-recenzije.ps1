param(
    [string]$SourceHtml,
    [switch]$Check
)

$ErrorActionPreference = 'Stop'
$profileUrl = 'https://ocenilekara.com/lekari/jugoslav-mijovic'
$pagePath = Join-Path $PSScriptRoot 'o-nama.html'
$utf8 = [Text.UTF8Encoding]::new($false)

if ($SourceHtml) {
    $source = [IO.File]::ReadAllText($SourceHtml, $utf8)
} else {
    $response = Invoke-WebRequest -UseBasicParsing -Uri $profileUrl -TimeoutSec 25
    $source = [Text.Encoding]::UTF8.GetString($response.RawContentStream.ToArray())
}

$heading = [regex]::Match($source, '(?s)<h1[^>]*>(.*?)</h1>').Groups[1].Value
$doctor = [Net.WebUtility]::HtmlDecode(($heading -replace '<[^>]*>', ''))
if ($doctor -notmatch 'Jugoslav\s+Mijovi') { throw 'The source did not return the expected doctor profile.' }

$articles = [regex]::Matches($source, '(?s)<article\b[^>]*\baria-label="Recenzija od ([^"]+)"[^>]*>(.*?)</article>')
$page = [IO.File]::ReadAllText($pagePath, $utf8)
$existingCards = [regex]::Matches($page, '(?s)<figure><div class="review-card"><blockquote>(.*?)</blockquote><span class="review-stars" aria-label="([1-5]) od 5 zvezdica".*?</span></div><figcaption><span class="review-initial" aria-hidden="true">.*?</span>(.*?)</figcaption></figure>')
$cards = foreach ($article in $articles) {
    $name = [Net.WebUtility]::HtmlDecode($article.Groups[1].Value).Trim()
    $body = $article.Groups[2].Value
    $score = [regex]::Match($body, 'aria-label="Ocena ([1-5])(?:[.,]0)? od 5"')
    $comment = [regex]::Match($body, '(?s)<div\s+data-truncatable-content\b[^>]*>(.*?)</div>')
    if (-not $name -or -not $score.Success -or -not $comment.Success) {
        throw 'A review could not be read. The previous cards were retained.'
    }

    $plain = [Net.WebUtility]::HtmlDecode(($comment.Groups[1].Value -replace '<br\s*/?>', ' ' -replace '<[^>]*>', ''))
    $words = ($plain.Trim() -split '\s+')
    if (-not $plain.Trim()) { throw 'A review has no text.' }

    $normalized = $plain -replace '[^\p{L}\p{N}]', ''
    $existing = $existingCards | Where-Object {
        $previous = [Net.WebUtility]::HtmlDecode(($_.Groups[1].Value -replace '<[^>]*>', '')) -replace '[^\p{L}\p{N}]', ''
        [Net.WebUtility]::HtmlDecode($_.Groups[3].Value) -ceq $name -and
            $_.Groups[2].Value -eq $score.Groups[1].Value -and
            $previous -and $normalized.Contains($previous)
    } | Select-Object -First 1
    if ($existing) {
        '          ' + $existing.Value
        continue
    }

    # Publish a brief excerpt and direct readers to the original profile.
    $excerpt = ($words | Select-Object -First 5) -join ' '
    if ($words.Count -gt 5) { $excerpt += [char]0x2026 }
    $safeName = [Net.WebUtility]::HtmlEncode($name)
    $safeExcerpt = [Net.WebUtility]::HtmlEncode($excerpt)
    $initial = [Net.WebUtility]::HtmlEncode([Globalization.StringInfo]::GetNextTextElement($name))
    $rating = [int]$score.Groups[1].Value
    $stars = ([string][char]0x2605 * $rating) + ([string][char]0x2606 * (5 - $rating))
    "          <figure><div class=""review-card""><blockquote>$safeExcerpt</blockquote><span class=""review-stars"" aria-label=""$rating od 5 zvezdica"">$stars</span></div><figcaption><span class=""review-initial"" aria-hidden=""true"">$initial</span>$safeName</figcaption></figure>"
}

if (@($cards).Count -lt 5) { throw 'The source returned fewer than five reviews. The previous cards were retained.' }

$track = [regex]::new('(?s)(<div class="review-slides" id="review-track"[^>]*>).*?(\r?\n[ \t]*</div>\r?\n[ \t]*</div>)')
if ($track.Matches($page).Count -ne 1) { throw 'The review track was not found uniquely.' }
$updated = $track.Replace($page, [Text.RegularExpressions.MatchEvaluator]{
    param($match)
    $match.Groups[1].Value + [Environment]::NewLine + ($cards -join [Environment]::NewLine) + $match.Groups[2].Value
}, 1)

$reviewSection = [regex]::Match($source, '(?is)<h2[^>]*>\s*Iskustva pacijenata.*?</h2>(.*?)<form\b').Groups[1].Value
$average = [regex]::Match($reviewSection, 'aria-label="Ocena ([0-5](?:[.,]\d+)?) od 5"')
if ($average.Success) {
    $displayAverage = $average.Groups[1].Value.Replace('.', ',')
    $updated = $updated -replace '(?<=data-review-average>)[^<]+', "$displayAverage / 5"
}

if (-not $Check -and $updated -cne $page) {
    $pending = Join-Path $PSScriptRoot ('.reviews-' + [Guid]::NewGuid().ToString('N') + '.tmp')
    $backup = "$pending.bak"
    try {
        [IO.File]::WriteAllText($pending, $updated, $utf8)
        [IO.File]::Replace($pending, $pagePath, $backup)
    } finally {
        if ([IO.File]::Exists($pending)) { [IO.File]::Delete($pending) }
        if ([IO.File]::Exists($backup)) { [IO.File]::Delete($backup) }
    }
}
Write-Output ("Read {0} verified review entries." -f @($cards).Count)
