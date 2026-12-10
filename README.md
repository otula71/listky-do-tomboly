# Lístky do tomboly v LuaLaTeXu
Soubor vygeneruje lístky do tomboly bez orámování, aby se dobře řezaly na řezačce. Je jich 16 na stránku bez ořezávání okrajů: 2 sloupce a 8 řádků (řádek vychází na 37,125 mm).

Lístků jsou 3 typy: hlavní výhry pro slosování, přímé výhry pro vyzvednutí a rádoby chytré kecy pro nevyhrávající. Ty se čerpají z přiloženého CSV, umístěného ve stejném adresáři. Nedělitelná mezera klasicky tilda <code>~</code>, ruční zalomení řádku pomocí <code>\\\\</code>.

Počty lístků lze nastavit na konci souboru v těle dokumentu, kde jsou cykly pro první dva typy. Třetí typ se tvoří podle počtu řádků v CSV souboru.

---

Výsledné PDF je samozřejmě nutné tisknout bez úpravy (přizpůsobení) velikosti strany, aby se nezmenšilo. V Linuxu jsem s tím měl dost velký problém, kdy tisk tohle nastavení zcela ignoroval. Povedlo se mi to obejít z příkazového řádku (parametr <code>-P číslo</code> je tam navíc, jedná se o volbu tisknuté strany, HP_M454ipp je název mé tiskárny)
> lp -P 2 -d HP_M454ipp -o print-scaling=none -o media=A4 tombola.pdf
