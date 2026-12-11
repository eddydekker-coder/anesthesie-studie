# Anesthesie Studie — installatie

Een webapp voor de opleiding anesthesiemedewerker. De voortgang wordt via Supabase gesynchroniseerd tussen laptop en telefoon. Zonder Supabase werkt alles ook, maar dan blijft de voortgang op het ene apparaat.

## Bestanden

| Bestand | Wat |
|---|---|
| `index.html` | De complete app (HTML, CSS en JavaScript in één bestand) |
| `manifest.webmanifest`, `icon-*.png` | Voor "Zet op beginscherm" (iPhone/Android) |
| `sw.js` | Offline-cache: de app opent ook zonder internet |
| `supabase.sql` | De database-tabel met beveiliging (RLS) |

## 1. Supabase (eenmalig, ±5 minuten)

Je kunt het Supabase-project van Voedinglog hergebruiken of een nieuw (gratis) project maken.

1. **SQL Editor → New query**: plak de inhoud van `supabase.sql` en klik op **Run**.
2. **Authentication → Users → Add user → Create new user**: maak een account voor je vrouw (e-mail + wachtwoord) en vink **Auto Confirm User** aan.
   *(Alternatief: zij maakt zelf een account via Instellingen in de app. Dan krijgt ze een bevestigingsmail, tenzij je bij Authentication → Providers → Email "Confirm email" uitzet.)*
3. **Project Settings → API**: kopieer de **Project URL** en de **anon public** key.
4. Open `index.html` in een teksteditor en vul bovenin in:

```js
window.APP_CONFIG = {
  supabaseUrl: 'https://JOUWPROJECT.supabase.co',
  supabaseAnonKey: 'eyJhbGciOi...'
};
```

De anon key mag in de pagina staan: de RLS-regels zorgen ervoor dat iedere gebruiker alleen de eigen rij kan lezen en wijzigen.

## 2. GitHub Pages

1. Maak een nieuwe repository (bijv. `anesthesie-studie`) en upload alle bestanden uit deze map.
2. **Settings → Pages → Branch: main / root → Save**.
3. Na een minuut staat de app op `https://<gebruikersnaam>.github.io/anesthesie-studie/`.

## 3. Op laptop en telefoon

- **iPhone**: open de link in Safari → Deel → **Zet op beginscherm**. De app opent dan schermvullend, als een gewone app.
- **Laptop**: open de link in Chrome/Edge/Safari (in Chrome kun je ook "Installeren" kiezen).
- Ga op elk apparaat naar **Instellingen** en log in met hetzelfde account. De pil rechtsboven/linksonder wordt dan groen: *Gesynchroniseerd*.

Synchroniseren gebeurt automatisch (een paar seconden na elke som of kaart, en zodra de app weer op de voorgrond komt). Als twee apparaten offline hebben geoefend, worden beide samengevoegd: er gaat niets verloren.

## Hoe de rekenmodule werkt

- **10 onderwerpen**, gebaseerd op de 9 leerdoelen medisch rekenen van de HU: eenheden, vloeibare medicatie, dosis per kg, procentoplossingen, verdunnen, infuuspomp, druppelsnelheid, spuitenpomp, zuurstofcilinder, per gift/per dag.
- **5 niveaus per onderwerp.** 3 goede antwoorden op rij → niveau omhoog, 2 fout op rij → niveau omlaag.
- **Instaptoets** (1 som per onderwerp) bepaalt het startniveau.
- **Slim oefenen** kiest steeds het onderwerp met de laagste beheersing (en recente fouten) vaker.
- **Foutanalyse** herkent het type fout: factor 10/100/1000 (eenhedentrap/komma), uur ↔ minuut, druppelfactor, afronding, verkeerde eenheid. Die statistiek staat op het overzicht.
- **Proeftoets**: 10 vragen, 30 minuten, met rekenmachine op het scherm (de HU-toets gebruikt ook een ingebouwde rekenmachine).
- Afronden volgens de HU-regels: druppels op hele getallen, de rest op 1 decimaal, en de eenheid telt mee.

Doseringen in de farmacologie-module zijn indicatief en bedoeld om te leren; het lesmateriaal en de lokale protocollen gaan altijd voor.
