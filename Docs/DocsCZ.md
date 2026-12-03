# Advent of Code 2026 – Dokumentace
## Obsah
[Orientace v souborech](#orientace-v-souborech)
## Orientace v souborech
<table>
  <tr>
    <td align="center" id="fig-hiearRootFolder">
      <img src="Images/HierRoot.png" alt="Obrázek 1 - Hierarchie root složky" width="300" /><br />
      <i>Obrázek 1 - Hierarchie root složky</i>
    </td>
    <td align="center" id="fig-hiearAOC-2026Folder">
      <img src="Images/HierRoot.png" alt="Obrázek 2 - Hierarchie AOC-2026 složky" width="300" /><br />
      <i>Obrázek 2 - Hierarchie AOC-2026 složky</i>
    </td>
  </tr>
</table>

Kód se nachází ve složce /AOC-2026/ [Obrázek 2](#fig-hiearAOC-2026Folder), kde je poté rozdělen do podložek podle dnů.

Hlavní soubor s main funkcí je AOC-2026.c nacházející se v /AOC-2026/.

Kód pro jednotlivé dny je ve složkách /AOC-2026/src/days/dayX/. Jejich název je poté den a číslo části ve formátu DayXpX.asm, kde X je číslo.

Ve složce /AOC-2026/src/utils/ je poté kód, který není specifický pro konkrétní den, jako například PrintText.asm, který slouží pro vypisování do konzole.

Data pro jednotlivé úlohy jsou poté v /Inputs/ [Obrázek 1](#fig-hiearRootFolder), kde jsou také roztříděny podle dnů do /Inputs/DayX/. Inputy jsou pojmenovány inputX.[přípona], přičemž číslo 1 se může vztahovat i pro ostatní části úlohy, pokud se input pro ně neměnil.
