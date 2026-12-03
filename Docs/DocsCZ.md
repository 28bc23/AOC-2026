# Obsah

[Orientace v souborech [2](#section)](#section)

[Den 1 [2](#den-1)](#den-1)

[Část 1 [2](#část-1)](#část-1)

[Princip řešení [2](#princip-řešení)](#princip-řešení)

[Ukázka kódu [3](#ukázka-kódu)](#ukázka-kódu)

[Část 2 [3](#část-2)](#část-2)

[Princip řešení [3](#princip-řešení-1)](#princip-řešení-1)

[Ukázka kódu [4](#ukázka-kódu-1)](#ukázka-kódu-1)

# \*\*\*\*

<span id="_Ref247213119" class="anchor"></span>Obrázek 1 - Hierarchie AOC-2026 složky

<figure>
<img src="./Images/image3.png" />
<figcaption><p><span id="_Ref247213093" class="anchor"></span>Obrázek 2 - Hierarchie root složky</p></figcaption>
</figure>

Orientace v souborech

Kód se nachází ve složce _/AOC-2026/ \[_[Obrázek 2](#_Ref247213119)_\]_, kde je poté rozdělen do podložek podle dnů.

Hlavní soubor s *main* funkcí je _AOC-2026.c_ nacházející se v _/AOC-2026/_.

Kód pro jednotlivé dny je ve složkách _/AOC-2026/src/days/dayX/_. Jejich název je poté den a číslo části ve formátu _DayXpX.asm_, kde _X_ je číslo.

Ve složce _/AOC-2026/src/utils/_ je poté kód, který není specifický pro konkrétní den, jako například _PrintText.asm_, který slouží pro vypisování do konzole.

Data pro jednotlivé úlohy jsou poté v _/Inputs/ \[[Obrázek 1](#_Ref247213093)\]_, kde jsou také roztříděny podle dnů do _/Inputs/DayX/_. Inputy jsou pojmenovány _inputX.\[přípona\]_, přičemž číslo 1 se může vztahovat i pro ostatní části úlohy, pokud se input pro ně neměnil.

# Den 1

Úloha spočívala v najití třech nejčastěji nebo nejméně opakovaných trojčlenných ID. Řešením pak byl součin těch tří ID.

## Část 1

Najít první tři nejčastěji opakovaná ID a vypočítat jejich součin.

### Princip řešení

Jelikož všechna ID jsou všechna stejně dlouhá prošel jsem soubor po 4 bajtech (bajt pro každý charakter, 3 pro ID a jeden pro charakter nového řádku).

ID jsem poté ukládal na heap alokovanou na dvojnásobek velikosti inputu + 8 bajtů navíc pro detekci konce. Heap jsem si _rozdělil_ na _řádky_ po 8 bajtech, přičemž v prvních čtyřech bylo zapsáno ID pro identifikaci a zbylé 4 bajty pro počet kolikrát se dané ID objevilo.

Po zapsání všech ID a jejich poštu kolikrát se každé objevilo jsem prošel heap od začátku mé struktury a porovnával které ID se objevili nejvíc krát.

Častost nalezených ID jsem poté vynásobil mezi sebou a výsledek pomocí _NumToAscii_ funkce ze souboru _NumAscii.asm_ a převedl na ascii charaktery, které jsem poté vypsal pomocí funkce _PrintText_ z _PrintText.asm_

### Ukázka kódu

<figure>
<img src="./Images/image5.png" style="width:4.21177in;height:5.64302in" />
<figcaption><p>Obrázek 3 - Hledání nejvíce opakovaných ID</p></figcaption>
</figure>

## Část 2

Najít první tři nejméně opakovaná ID a vypočítat jejich součin.

### Princip řešení

Vzal jsem řešení z [Část 1](#část-1) a jen jsem prakticky zaměnil porovnání větší než za menší než.

### Ukázka kódu

<figure>
<img src="./Images/image6.png" style="width:3.7714in;height:5.64706in" />
<figcaption><p>Obrázek 4 - Ukázka největší změny oproti <a href="#část-1">Část 1</a></p></figcaption>
</figure>
