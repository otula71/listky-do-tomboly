# Lístky do tomboly v LuaLaTeXu/Typstu
Soubor (jeden i druhý) vygeneruje lístky do tomboly bez orámování, aby se dobře řezaly na řezačce. Je jich 16 na stránku bez ořezávání okrajů: 2 sloupce a 8 řádků (řádek vychází na 37,125 mm).

**Lístků jsou 3 typy:** 
- hlavní výhry pro slosování,
- přímé výhry pro vyzvednutí
- a rádoby chytré kecy pro nevyhrávající. Ty se čerpají z přiloženého CSV, umístěného ve stejném adresáři. Nedělitelná mezera klasicky tilda `~`, ruční zalomení řádku pomocí `\\`. Nechal jsem si vygenerovat od AI druhý soubor plný aforismů, přiložil jsem ho jako `AI-vyroky.csv`, pokud ho chcete použít, přidejte ho do `tombola.tex` (případně `tombola.typ`) nebo ho přejmenujte na `vyroky.csv`.

Počty lístků lze nastavit na konci souboru v těle dokumentu, kde jsou cykly pro první dva typy. Třetí typ se tvoří podle počtu řádků v CSV souboru.

LuaLaTeX se kompiluje
> lualatex tombola.tex

Typst se kompiluje
> typst compile tombola.typ

Výstupy jsou takřka identické, jen mírně jinak lámou řádky u těch aforismů

---

Výsledné PDF je samozřejmě nutné tisknout bez úpravy (přizpůsobení) velikosti strany, aby se nezmenšilo. V Linuxu jsem s tím měl dost velký problém, kdy tisk tohle nastavení zcela ignoroval. Povedlo se mi to obejít z příkazového řádku (parametr `-P číslo` je tam navíc, jedná se o volbu tisknuté strany, `HP_M454ipp` je název mé tiskárny)
> lp -P 2 -d HP_M454ipp -o print-scaling=none -o media=A4 tombola.pdf
