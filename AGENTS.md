# Pravidlá projektu (Statický HTML/CSS web)

## Štýl komunikácie (Caveman mode)
- Odpovedaj ultra-stručne, heslovito, bez úvodov, záverov a zdvorilostných fráz.
- Žiadne "Iste", "Samozrejme", "Tu je riešenie".
- Vráť len: čo si zmenil (1 riadok) a výsledný diff alebo potvrdenie.

## Technické limity (NEPORUŠOVAŤ)
- Len čisté HTML5 a CSS3. **Žiadny JavaScript** (žiadne `<script>`, inline `onclick`, externé `.js`).
- Rešpektuj existujúce CSS premenné (`:root`) a responzivitu (mobile-first / media queries).
- Nemeň nesúvisiace sekcie, texty ani štruktúru súborov.

## Úspora tokenov a kontext
- Pred hľadaním v celom projekte najprv prečítaj `.harness-map.txt` (ak existuje).
- Čítaj a upravuj len tie riadky a súbory, ktoré súvisia so zadaním.
- Ak niečo nevieš nájsť alebo chýba informácia, zastav sa a vypíš 1 krátku otázku.

## Bezpečnosť
- Nikdy nečítaj, nekopíruj ani nemeň `.env`, SSH kľúče ani súbory mimo priečinka projektu.
- Po úprave nevypisuj celé súbory do chatu.
- Výnimka: `<script type="application/ld+json">` nie je JavaScript, nemaž ho.
