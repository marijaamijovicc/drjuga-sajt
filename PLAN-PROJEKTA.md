# Plan izrade sajta pedijatrijske ordinacije Dr Juga

## Potvrđene izmene za prvu verziju

- Adresa je **Požeška 14/1, Banovo brdo, Beograd**. Koristi [Google Maps link koji je dostavio korisnik](https://maps.app.goo.gl/4KovSdm319RNiKjm7) za smernice.
- Zakazivanje je telefonom na **062 319 113** ili **065 334 7223**. Radno vreme dodaj tek kada bude potvrđeno.
- Paleta je narandžasta `#F38121`, tamnoplava `#262569`, žuta `#FFE40A` i bela `#FDFEFF`. Korisnik je dostavio tablu inspiracije kao polazište za kompoziciju i delove slagalice.
- Portret i obe varijante logotipa nalaze se u folderu `slike`. Lokalni pregled otvori preko fajla `index.html`. Pet stranica koristi isti `stil.css`.
- Na FAQ-u koristi potvrđene podatke o adresi i zakazivanju. Za detalje o pripremi pregleda uputi roditelje na ordinaciju.

## Zadatak za Codex

Napravi responzivan informativni sajt pedijatrijske ordinacije Dr Juga na Banovom brdu u Beogradu. Roditelji treba brzo da pronađu ko je dr Jugoslav Mijović, iskustva pacijenata, način zakazivanja i tačnu lokaciju. Koristi srpski jezik, latinicu sa dijakriticima i jednostavan ton. Obuhvati pet stranica iz tabele i zajedničko zaglavlje i podnožje.

Pre rada preuzmi potvrđene materijale iz Figma fajla i lokalnog foldera. Za svaki podatak koji se objavljuje zabeleži izvor i datum provere. Za adresu, kontakt i radno vreme koristi podatke koje potvrdi ordinacija. Za privremeni lokalni pregled možeš prikazati labele koje jasno označavaju podatak za dopunu. U javnu verziju uvrsti samo potvrđene podatke.

## Figma materijali

| Materijal | Čvor | Kako ga koristiti |
| --- | --- | --- |
| Glavni portret | [Slika za početnu](https://www.figma.com/design/tY61oFreiSqpFX3KNnMM4V/random-projekti?node-id=4-7) | Koristi upravo ovu fotografiju u uvodnoj sekciji. Sačuvaj proporcije i vidljivost lica na svim širinama. Proveri providnost u originalnom izvozu. |
| Rezervni portret | [Slika za početnu – rezerva](https://www.figma.com/design/tY61oFreiSqpFX3KNnMM4V/random-projekti?node-id=4-16) | Drži kao rezervu ako glavni izvoz nije upotrebljiv. |
| Logo | [Varijante logotipa](https://www.figma.com/design/tY61oFreiSqpFX3KNnMM4V/random-projekti?node-id=1-2) | Levi čvor `1:3` ima belu podlogu. Desni `1:27` se u pregledu prikazuje bez bele podloge i oba sloja imaju isti naziv. Proveri alfa kanal pri izvozu. Providnu verziju koristi u zaglavlju i podnožju, a belu tamo gde je potrebna bela podloga. Očuvaj originalne proporcije i natpis. |
| Paleta | [Boje](https://www.figma.com/design/tY61oFreiSqpFX3KNnMM4V/random-projekti?node-id=1-7) | Očitaj HEX iz svojstva Fill za narandžastu `1:8`, plavu `1:9`, žutu `1:11` i belu pozadinu `1:14`. Uvedi CSS promenljive `--brand-orange`, `--brand-blue`, `--brand-yellow` i `--page-background`. |
| Vizuelni uzori | [Inspo](https://www.figma.com/design/tY61oFreiSqpFX3KNnMM4V/random-projekti?node-id=1-29) | Pregledaj sva četiri primera `1:31`, `1:34`, `3:3` i `4:30`. Primeni kompoziciju koja najbolje odgovara portretu i rasporedu teksta, uz vizuelni identitet ordinacije. Ako je dostavljen konkretan primer, prati njega. |
| Izvori sadržaja | [Relevantni linkovi](https://www.figma.com/design/tY61oFreiSqpFX3KNnMM4V/random-projekti?node-id=4-36) | Koristi inventar izvora u nastavku. |

Pregled od 1. decembra 2026. potvrdio je glavni portret, prikaz obe verzije logotipa, nazive četiri boje i čvorove inspiracije. Figma je dostigla limit poziva za pregled palete i inspiracije, a korisnik je naknadno dostavio tačne HEX vrednosti i tablu inspiracije. Izvezi originalne slojeve kao lokalne fajlove. Privremene Figma URL-ove koristi samo za preuzimanje materijala. Za fotografiju napravi optimizovane WebP varijante odgovarajućih širina i zadrži transparentnost ako je prisutna u originalu.

## Sadržaj i javni izvori iz Figme

| Izvor | Upotreba i stanje provere |
| --- | --- |
| [Oceni lekara](https://ocenilekara.com/lekari/jugoslav-mijovic) | Profil navodi dr Jugoslava Mijovića kao specijalistu pedijatrije i sadrži iskustva pacijenata o doktoru. U dostupnom prikazu stoji 5/5 na osnovu pet ocena. Proveri zbir neposredno pre objave i u prikazu označi portal kao izvor. Podaci o Domu zdravlja Čukarica pripadaju toj ustanovi. |
| [Instagram @drjuga](https://www.instagram.com/drjuga/) | Proveri profil, biografiju i istaknute objave za kontakt, zakazivanje, radno vreme i adresu ordinacije. Sadržaj profila nije bio dostupan tokom pripreme plana. |
| [Škola Ruđer Bošković](https://osboskovic.edu.rs/%D0%B3%D0%BE%D1%81%D1%82-%D0%BF%D1%80%D0%B5%D0%B4%D0%B0%D0%B2%D0%B0%D1%87-3/) | Škola potvrđuje gostovanje dr Mijovića u četvrtom razredu. Koristi kao referencu za biografiju ili rubriku o javnim nastupima. |
| [WANNABE Magazine](https://wannabemagazine.rs/tag/dr-jugoslav-mijovic/) | Dostupna je stranica oznake sa imenom doktora. Za rubriku o javnim nastupima prvo pronađi i proveri konkretnu objavu. |
| [Prva TV](https://www.prva.rs/zivot/zdravlje/u-vrticima-se-siri-virus-sa-simptomima-slicnim-malim-boginjama-pedijatar-objasnio-kako-ih-razlikovati-video-2282358) | Dostupan je prilog sa dr Mijovićem kao sagovornikom. Linkuj prilog iz kratke rubrike o javnim nastupima. |
| [YouTube snimak](https://www.youtube.com/watch?v=tfV5jYjhGcg) | Snimak nije bio dostupan za proveru. Proveri naslov, kanal i učešće doktora pre dodavanja. |

U rubrici „Iskustva pacijenata“ prikaži nekoliko sažetaka javnih komentara uz link do profila. Ako je odobreno citiranje, koristi kratke verne odlomke sa jasnim izvorom. Izostavi imena dece, dijagnoze i detalje koji bi ih mogli identifikovati. Ako ponovna provera vrati samo zbirnu ocenu, prikaži je sa brojem ocena i linkom ka profilu.

## Stranice i ponašanje

| Stranica | Predložena putanja | Sadržaj |
| --- | --- | --- |
| Početna | `/` | Uvod sa nazivom ordinacije, kratkom potvrđenom porukom, portretom iz čvora `4:7` i jasnim linkovima „Kontakt“ i „Pogledajte lokaciju“. Ispod uvoda dodaj kratak tekst o doktoru i veze ka iskustvima pacijenata i čestim pitanjima. |
| O nama | `/o-nama/` | Odobren opis ordinacije i sažeta biografija dr Jugoslava Mijovića. Dodaj odeljak „Iskustva pacijenata“ na sidru `#iskustva` i proverene linkove iz rubrike o gostovanjima. |
| FAQ | `/faq/` | Naslov „Česta pitanja“. Pripremi pitanja o zakazivanju, prvoj poseti, otkazivanju termina i dolasku. Objavi odgovore koje potvrdi ordinacija. Koristi `details` i `summary` radi rada tastaturom i bez JavaScripta. |
| Kontakt | `/kontakt/` | Oba potvrđena telefona za zakazivanje sa `tel:` vezama. E-mail i radno vreme dodaj kada ih ordinacija potvrdi za objavu. Dodaj potvrđeni kanal na Instagramu i link do lokacije. Kontakt ostaje informativan, bez prikupljanja zdravstvenih podataka. |
| Lokacija | `/lokacija/` | Prikaži potvrđenu ulicu i broj, Banovo brdo, Beograd. Dodaj Google Maps mapu sa oznakom na tačnom ulazu ili odobrenoj tački, kao i zaseban link „Otvori u Google mapama“. Adresa i link treba da budu dostupni i ako se mapa ne učita. |

### Vizuelna pravila i pristupačnost

- Na desktopu postavi tekst i glavnu akciju uz portret u dvokolonski raspored. Na telefonu složi tekst, akcije i portret u jednu kolonu. Uskladi tačan kadar i odnos veličina sa odabranom slikom iz sekcije „Inspo“.
- Koristi belu podlogu iz Figma palete i dovoljno prostora između grupa sadržaja. Dodaj delove slagalice u narandžastoj, plavoj i žutoj kao akcente oko portreta i između odabranih sekcija. Drži ih van teksta, lica i dugmadi. Dekorativne elemente sakrij od čitača ekrana i izuzmi iz redosleda fokusa.
- U zaglavlju poveži logo sa početnom i prikaži svih pet stavki menija. Na telefonu dodaj dugme za otvaranje menija sa ispravnim stanjem `aria-expanded` ako je meni sklopiv. Označi aktivnu stranicu.
- Koristi semantički HTML, jedan glavni naslov po stranici, vidljiv fokus, čitljivu tipografiju sa srpskim dijakriticima i adekvatan kontrast teksta i kontrola. Za portret koristi alt tekst „Dr Jugoslav Mijović“. Za okvir mape koristi naslov „Lokacija ordinacije Dr Juga“ i odloženo učitavanje.
- Za svaku stranicu pripremi jedinstven naslov dokumenta i opis. Kada domen bude poznat, podesi kanonske URL-ove i mapu sajta. Podatke o ordinaciji u metapodatke unesi iz istog potvrđenog izvora koji koristiš za kontakt i lokaciju.

## Redosled izrade

1. **Priprema sadržaja i materijala.** Proveri lokalne fajlove, očitaj Figma paletu, pregledaj inspiraciju i izvezi portret i obe varijante logotipa. Prikupi podatke za kontakt i mapu, odobrenu biografiju i odgovore za FAQ. Zabeleži tačne javne izvore recenzija.
2. **Osnova sajta.** Prvo proveri postoji li odabrani tehnološki pristup u projektu. Ako je projekat i dalje prazan, uradi statički sajt sa HTML-om, CSS-om i JavaScriptom samo za interakcije koje ga zahtevaju. Uspostavi pet ruta, zajedničku navigaciju, podnožje i jedno mesto za podatke koji se ponavljaju.
3. **Početna i vizuelni sistem.** Uvedi boje iz Figme, tipografiju i razmake. Složi uvod sa portretom i slagalicom, zatim proveri da li se isti elementi dobro ponašaju na telefonu i desktopu. Uporedi rezultat sa odabranim uzorom.
4. **Preostale stranice.** Unesi odobrene tekstove, iskustva sa izvorom i proverene medijske linkove. Poveži FAQ, kontakt i mapu sa navigacijom i akcijama sa početne.
5. **Završna provera.** Pokreni projekat lokalno i proveri svaku rutu direktnim otvaranjem i kroz meni. Testiraj na širinama približno 360, 768 i 1440 px, tastaturom i na telefonu. Proveri da nema horizontalnog skrolovanja, da svi linkovi, telefon i FAQ rade, da se portret i logo učitavaju lokalno i da Google Maps vodi do identične adrese koja je ispisana na sajtu.
6. **Predaja.** Ostavi u projektu komandu za pokretanje i mesto za izmenu poslovnih podataka. Evidentiraj šta je provereno. Objavu uradi kada su potvrđeni kontakt, mapa i sadržaj.

## Materijali za naknadnu dopunu

Radno vreme, e-mail i detaljnije FAQ odgovore dodaj kada ih ordinacija potvrdi. Za novu biografiju ili dodatne javne nastupe koristi proverljive izvore i odobren tekst.

Sajt je spreman za predaju kada svih pet stranica radi, portret i slagalica prate vizuelni uzor i paletu, iskustva pacijenata imaju izvor, a na telefonu i desktopu može da se dođe do potvrđenog kontakta i lokacije.
