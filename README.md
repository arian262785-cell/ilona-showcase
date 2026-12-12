# Ilona — 100 % Offline-KI für schweigepflichtige Berufe (§ 203 StGB) & den Mittelstand

> **Null Cloud. Null Outbound-Datenverkehr. Verifizierte Präzision auf normaler Mac-Hardware (ab 8 GB RAM).**

**Ilona** ist ein vollständig lokal lauffähiges KI-Assistenzsystem für Rechtsanwälte, Notare, Steuerberater, Wirtschaftsprüfer, Ärzte/Kliniken und datensensible Industrie- und Mittelstandsunternehmen.

## Warum Ilona?

1. **100 % Air-Gap / Datensouveränität (§ 203 StGB & DSGVO):**
   - Läuft vollständig lokal auf Apple-Silicon-Hardware (bereits ab 8 GB RAM).
   - **0 Bytes Outbound:** Keine externe Cloud-API, keine Telemetrie, kein US CLOUD Act.
   - Selbst überprüfbar durch jeden IT-Leiter mit [`scripts/verify_airgap.sh`](./scripts/verify_airgap.sh).
2. **Haftungssichere Halluzinationssicherung:**
   - Statt bei fehlenden oder widersprüchlichen Vertrags-, Bilanz- oder Dosierungsangaben zu raten, stoppt Ilona deterministisch mit `⚠ NICHT VERIFIZIERT` und fordert Klärung an.
3. **Schlüsselfertige Auslieferung:**
   - Als signierte macOS-App (`Ilona.dmg`) mit 100 % offline prüfbarer Ed25519-Lizenz (`ilona.lic`) — oder als vorkonfigurierte **Ilona Box** (Mac mini, einstecken und sofort lokal arbeiten).

## Inhalte dieses öffentlichen Prüf- & Showcase-Repositories

- [`index.html`](./index.html) — Produkt-Vorschau & Paketübersicht (Ilona Pro, Ilona Box, Enterprise).
- [`scripts/verify_airgap.sh`](./scripts/verify_airgap.sh) — Unabhängiges Prüfskript zur Verifikation von **0 Bytes externem Netzwerkverkehr**.
- [`benchmarks/audit_suite.json`](./benchmarks/audit_suite.json) — Öffentliche Black-Box-Prüfkriterien für Vertrags-, Gesellschafts-, Steuer- und Klinik-Härtetests.

## Live-Demo & Pilotanfrage

- **Telefon (Büro Ariila):** `+49 621 43786527`
- **E-Mail:** `ariila262785@gmail.com`

*(Hinweis: Dieses Repository enthält ausschließlich die öffentliche Produkt-Dokumentation, Black-Box-Prüfkriterien und das Air-Gap-Verifikationsskript. Der proprietäre Programmcode ist nicht Teil dieses öffentlichen Repositories.)*
