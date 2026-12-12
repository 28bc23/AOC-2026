# Advent of Code 2026 – Dokumentace
## Obsah
- [Orientace v souborech](#orientace-v-souborech)
- [Den 1](#den-1)
  - [Část 1](#část-1)
    - [Princip řešení](#princip-řešení)
    - [Ukázka kódu](#ukázka-kódu)
  - [Část 2](#část-2)
    - [Princip řešení](#princip-řešení-1)
    - [Ukázka kódu](#ukázka-kódu-1)
- [Den 2](#den-2)
  - [Část 1](#část-1-1)
    - [Princip řešení](#princip-řešení-2)
    - [Ukázka kódu](#ukázka-kódu-2)
  - [Část 2](#část-2-1)
    - [Princip řešení](#princip-řešení-3)
- [Den 3](#den-3)
  - [Část 1](#část-1-2)
    - [Princip řešení](#princip-řešení-4)
  - [Část 2](#část-2-2)
    - [Princip řešení](#princip-řešení-5)
    - [Ukázka a poznámky ke kódu](#ukázka-a-poznámky-ke-kódu)
  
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

Kód se nachází ve složce `/AOC-2026/` [[Obrázek 2](#fig-hiearAOC-2026Folder)], kde je poté rozdělen do podložek podle dnů.

Hlavní soubor s main funkcí je `AOC-2026.c` nacházející se v `/AOC-2026/`.

Kód pro jednotlivé dny je ve složkách `/AOC-2026/src/days/dayX/`. Jejich název je poté den a číslo části ve formátu `DayXpX.asm`, kde *X* je číslo.

Ve složce `/AOC-2026/src/utils/` je poté kód, který není specifický pro konkrétní den, jako například `PrintText.asm`, který slouží pro vypisování do konzole.

Data pro jednotlivé úlohy jsou poté v `/Inputs/` [[Obrázek 1](#fig-hiearRootFolder)], kde jsou také roztříděny podle dnů do `/Inputs/DayX/`. Inputy jsou pojmenovány `inputX.[přípona]`, přičemž číslo 1 se může vztahovat i pro ostatní části úlohy, pokud se input pro ně neměnil.



## Den 1
Úloha spočívala v najití třech nejčastěji nebo nejméně opakovaných trojčlenných *ID*. Řešením pak byl součin těch tří *ID*.

### Část 1
Najít první tři nejčastěji opakovaná *ID* a vypočítat jejich součin.

#### Princip řešení
Jelikož všechna *ID* jsou všechna stejně dlouhá prošel jsem soubor po 4 bajtech (bajt pro každý charakter, 3 pro *ID* a jeden pro charakter nového řádku).

*ID* jsem poté ukládal na heap alokovanou na dvojnásobek velikosti inputu + 8 bajtů navíc pro detekci konce. Heap jsem si rozdělil na řádky po 8 bajtech, přičemž v prvních čtyřech bylo zapsáno *ID* pro identifikaci a zbylé 4 bajty pro počet kolikrát se dané *ID* objevilo.

Po zapsání všech *ID* a jejich poštu kolikrát se každé objevilo jsem prošel heap od začátku mé struktury a porovnával, které *ID* se objevili nejvíc krát.

Častost nalezených *ID* jsem poté vynásobil mezi sebou a výsledek pomocí NumToAscii funkce ze souboru NumAscii.asm a převedl na ascii charaktery, které jsem poté vypsal pomocí funkce PrintText z PrintText.asm

#### Ukázka kódu

<table>
  <tr>
    <td align="center" id="fig-Day1p1">
      <img src="Images/Day1p1Showcase.png" alt="Obrázek 3 - Hledání nejvíce opakovaných ID" width="600" /><br />
      <i>Obrázek 3 - Hledání nejvíce opakovaných ID</i>
    </td>
  </tr>
</table>

### Část 2
Najít první tři nejméně opakovaná *ID* a vypočítat jejich součin.

#### Princip řešení
Vzal jsem řešení z [Část 1](#část-1) a jen jsem prakticky zaměnil porovnání větší než za menší než.

#### Ukázka kódu
<table>
  <tr>
    <td align="center" id="fig-Day1p2">
      <img src="Images/Day1p2Showcase.png" alt="Obrázek 4 - Ukázka největší změny oproti Část 1" width="600" /><br />
      <i>Obrázek 4 - Ukázka největší změny oproti <a href="#den-1">Část 1</a></i>
    </td>
  </tr>
</table>

## Den 2
Je zde pole vlajek, které se opakují v pořadí `ROYGBV`. Input je zde *program*, který nám říká, na jakou vlajku se máme posunout, přičemž posun o jednu vlajku dopředu je jeden krok. Začíná se vždy na `R`.

### Část 1
Spočítat, kolik podle programu musíme udělat celkově kroků.

#### Princip řešení
Mám buffer, ve který obsahuje vlajky ve správném pořadí. Přečtu si první cílovou vlajku z inputu a postupně procházím dokolečka buffer, zároveň zvýším o 1 počítadlo pro kroky. Pak jen porovnávám, zda se momentální vlajka rovná té cílové. Pokud ano, posunu se na další cílovou vlajku. Toto opakuji, dokud nedorazím na konec inputu.
<table>
  <tr>
    <td align="center" id="fig-Day2p1Diagram">
      <img src="Images/Day2p1Diagram.jpeg" alt="Obrázek 5 - Diagram logiky programu" width="600" /><br />
      <i>Obrázek 5 - Diagram logiky programu</i>
    </td>
  </tr>
</table>

#### Ukázka kódu
<table>
  <tr>
    <td align="center" id="fig-Day2p1Shift">
      <img src="Images/Day2p1-shifting.png" alt="Obrázek 6 - Počítání kroků a kontrola, zda je cíl" width="600" /><br />
      <i>Obrázek 6 - Počítání kroků a kontrola, zda je cíl</i>
    </td>
    <td align="center" id="fig-Day2p1Goal">
      <img src="Images/Day2p1-goal.png" alt="Obrázek 7 - Nastavení nového cíle, kontrola konce" width="600" /><br />
      <i>Obrázek 7 - Nastavení nového cíle, kontrola konce</i>
    </td>
  </tr>
</table>

### Část 2
Přeuspořádat *program* (input), tak abychom dostali co největší počet kroků. Řešením je tento maximální počet kroků pro náš input.

#### Princip řešení
Jelikož vlajky, po kterých se pohybujeme jsou ve fixním pořadí, tak víme že největší vzdálenost je, když další vlajka, na kterou máme jít je ta samá jako ta na které stojíme, čímž urazíme 6 kroků (více kroků urazit nejde, jelikož máme jen 6 opakujících se vlajek). Jelikož ale máme v našem programu jen omezené množství od každé vlajky, tak poté co nám daná 6 kroková vlajka dojde je nejvýhodnější ta o 1 blíž k současné, čímž tedy pro první krok získáme jen 5 kroků, 6 kroková cesta ale momentálně nejde, takže to nejlepší možnost.

Jelikož začínáme vždy na vlajce `R`, tak je nejvýhodnější vzít všechny `R` vlajky v našem programu a dát je na začátek. Poté je nejvýhodnější ta o 1 zpátky což je `V`, to nám sice dá na první cestu jen 5 kroků ale pak zase 6. Poté je nejvýhodnější `B`, `G`, `Y` a nakonec `O`.

Ve zkratce prostě je seřadíme podle vzdálenosti od `R` od největší po nejmenší čímž dostaneme **`RVBGYO`**, takže můj kód jen spočítá kolikrát je tam každá vlajka a pak je zapíše v tomto pořadí. Na konci pak jen zavolám kód z [Část 1](#část-1-1), abych dostal celkový počet kroků.


## Den 3
Zjistit počet stromů (hashtagů) tvořících čtverec.
### Část 1
Zjistit počet stromů, které tvoří nenatočený čtverec.
<table>
  <tr>
    <td align="center" id="fig-Day3p1TreeSquare">
      <img src="Images/NotRotatedTreeSquareImg.png" alt="Obrázek 8 - Ukázka nenatočeného čtverce stromů" width="180" /><br />
      <i>Obrázek 8 - Ukázka nenatočeného čtverce stromů</i>
    </td>
  </tr>
</table>

#### Princip řešení
Projít každé políčko gridu, pokud se na políčku nachází strom zkontrolovat políčka pod ním, vpravo od něj a šikmo doprava dolu, pro stranu `a+1`, kde *a* je strana předchozího čtverce, dokud strana *a* nepřeteče mimo grid. (a začíná na 0, v kodu je reprezentováno registrem `r8`)
<table>
  <tr>
    <td align="center" id="fig-Day3p1Diagram">
      <img src="Images/Day3p1Diagram.jpeg" alt="Obrázek 9 - diagram programu Day3p1 (kód se mírně liší)" width="600" /><br />
      <i>Obrázek 9 - diagram programu Day3p1 (kód se mírně liší)</i>
    </td>
  </tr>
</table>

### Část 2
K počtu čtverců z [Část 1](#část-1-2) se nyní počítají i natočené čtverce stromů.
<table>
  <tr>
    <td align="center" id="fig-Day3p2TreeSquareRotated">
      <img src="Images/RotatedTreeSquareImg.png" alt="Obrázek 10 - Ukázka natočeného čtverce stromů" width="180" /><br />
      <i>Obrázek 10 - Ukázka natočeného čtverce stromů</i>
    </td>
  </tr>
</table>

#### Princip řešení
Pro nalezení natočeného čtverce stromů jsem použil odkrokování podle stran pravoúhlého trojúhelníku, kde strana *a* z [Část 1](#část-1-2) nyní představuje délku odvěsny ležící na relativní ose *X* (horizontální) a přidal jsem další neznámou stranu *b* (registr `r12`), která reprezentuje délku odvěsny ležící na relativní ose *Y* (vertikální). Pro každou stranu *a* se *b* zvyšuje o 1 a kontroluje se, zda nenašla natočený čtverec, dokud přepona trojúhelníku nevyteče z gridu.
<table>
  <tr>
    <td align="center" id="fig-Day3p2TreeSquareRotatedTriangle">
      <img src="Images/RotatedTreeSquareTriangleImg.png" alt="Obrázek 11 - Ukázka trojúhelníků v gridu stromů" width="200" /><br />
      <i>Obrázek 11 - Ukázka trojúhelníků v gridu stromů</i>
    </td>
  </tr>
</table>

<table>
  <tr>
    <td align="center" id="fig-Day3p2Diagram">
      <img src="Images/Day3p2Diagram.jpeg" alt="Obrázek 12 - Diagram pro loop pro hledání natočených stromových čtverců (kód se mírně liší)" width="600" /><br />
      <i>Obrázek 12 - Diagram pro loop pro hledání natočených stromových čtverců (kód se mírně liší)</i>
    </td>
  </tr>
</table>

#### Ukázka a poznámky ke kódu
Teoreticky jsem mohl začít pracovat s `r12` už na 0 a přepsat starý kód pro hledání nenatočených čtverců do této nové loop, aby bylo vše pohromadě a přehlednější, ale nechtělo se mi to dělat.
<table>
  <tr>
    <td align="center" id="fig-Day3p2NewCode">
      <img src="Images/KodForFindingRotatedSquaresOfTreesDay3p2.png" alt="Obrázek 13 - Ukázka nového kódu pro Den 3 část 2" width="600" /><br />
      <i>Obrázek 13 - Ukázka nového kódu pro Den 3 část 2</i>
    </td>
  </tr>
</table>
