// Překlad: typst compile tombola.typ
// Fonty: typst fonts   (vlastní složka: typst compile --font-path ./fonty tombola.typ)

// ============================ NASTAVENÍ ============================

#let font-main = "Linux Biolinum"     // libovolný font z `typst fonts`

// Rozměry lístku: 2 sloupce x 8 řádků na A4
#let ticket-w = 105mm
#let ticket-h = 37.125mm

// Vnitřní odsazení (padding)
#let padx = 10mm      // vlevo a vpravo
#let pady = 5mm       // nahoře a dole

// Číslo na hlavních cenách
#let num-color = rgb("#C0392B")
#let num-size = 28pt

// Linka kolem čísla
#let rule-thick = 1.3pt
#let rule-gap = 4mm        // mezera mezi linkou a číslem
#let rule-edge = false     // false = linka končí u paddingu, true = až k okraji lístku

// Číslo na přímých výhrách
#let tombola-color = rgb("#199F5d")

// Soubor s texty pro třetí typ lístků (jeden lístek = jeden řádek souboru)
#let csv-file = "vyroky.csv"

// Každý typ lístků začne na nové straně (jinak spojit do jednoho pole)
#let separate-sheets = true

// ============================ OBSAH LÍSTKŮ ============================

#set text(font: font-main, lang: "cs", size: 12pt)
#set par(leading: 0.6em, spacing: 0pt, linebreaks: "optimized")

// 1) hlavní cena
#let body-main(n) = {
  set align(center)
  // okraje textu = výška číslic, aby byly linky přesně uprostřed číslic
  let number = text(
    size: num-size, weight: "bold", fill: num-color,
    top-edge: "cap-height", bottom-edge: "baseline",
  )[#n]
  let ext = if rule-edge { padx } else { 0pt }
  pad(x: -ext, grid(
    columns: (1fr, auto, 1fr),
    column-gutter: rule-gap,
    align: horizon,
    line(length: 100%, stroke: (paint: num-color, thickness: rule-thick)),
    number,
    line(length: 100%, stroke: (paint: num-color, thickness: rule-thick)),
  ))
  v(4mm)
  text(size: 20pt)[Los vyhrává *hlavní* cenu]
  v(4mm)
  text(size: 13pt)[Slosování proběhne v hlavním sále.]
}

// 2) konkrétní cena
#let body-prize(n) = {
  set align(center)
  text(size: 23pt)[Los vyhrává cenu č.~*#text(fill: tombola-color)[#n]*]
  v(5mm)
  text(size: 12pt)[Cenu si vyzvedněte v salonku s tombolou.]
}


// 3) text z tabulky, zalamuje se v šířce lístku minus padding
//    ~ = pevná mezera,  \\ (dvě zpětná lomítka) = zalomení řádku, -- = pomlčka –,  --- = pomlčka —
#let body-line(s) = {
  set align(center)
  let parts = s.split("\\\\").map(p => p
    .replace("~", "\u{a0}")        // pevná mezera
    .replace("---", "\u{2014}")    // --- -> em pomlčka —
    .replace("--", "\u{2013}")     // -- -> en pomlčka –
  )
  text(size: 14pt, parts.join(linebreak()))
}

// ============================ MECHANIKA ============================

#let sheet(tickets) = page(
  paper: "a4", margin: 0pt,
  place(top + left, grid(
    columns: (ticket-w,) * 2,
    rows: (ticket-h,) * 8,
    inset: (x: padx, y: pady),
    align: center + horizon,
    ..tickets.map(t => block(width: 100%, t)),
  )),
)

#let sheets(tickets) = for chunk in tickets.chunks(16) { sheet(chunk) }

// Načtení CSV: jeden lístek = jeden neprázdný řádek
#let csv-lines = (
  read(csv-file)
    .replace("\r", "")
    .split("\n")
    .map(l => l.trim())
    .filter(l => l != "")
    .map(l => if l.len() > 1 and l.starts-with("\"") and l.ends-with("\"") { l.slice(1, -1) } else { l })
)

#let t-main = range(1, 11).map(body-main)
#let t-prize = range(1, 201).map(body-prize)
#let t-line = csv-lines.map(body-line)

#if separate-sheets {
  sheets(t-main)
  sheets(t-prize)
  sheets(t-line)
} else {
  sheets(t-main + t-prize + t-line)
}
