# VHDL Mini Projects

Zbiór prostych układów cyfrowych oraz rozwiązań zadań egzaminacyjnych napisanych w języku VHDL. Projekt służy do nauki podstaw projektowania układów cyfrowych i symulacji przy użyciu otwartych narzędzi.

## Struktura projektu

* `src/` – Kody źródłowe układów (entity + architecture).
* `tb/` – Testbenche (symulacje) weryfikujące działanie układów.

## Zawartość

### Podstawowe komponenty
* **Counter** (`counter.vhd`) – Prosty licznik.
* **D Flip-Flop** (`d_ff.vhd`) – Przerzutnik typu D.
* **Multiplexer** (`mux.vhd`) – Multiplekser.
* **Shift Register** (`shift_reg.vhd`) – Rejestr przesuwny.

### Zadania egzaminacyjne (`egz_...`)
Rozwiązania zadań z egzaminu (logika RTL).
* *Uwaga: Te pliki zawierają samą logikę układu i nie posiadają dedykowanych testbenchów w folderze `tb/`.*
* `egz_licznik_bcd.vhd` – Licznik BCD.
* `egz_mono.vhd` – Układ monostabilny.
* `egz_rejest.vhd` – Rejestr przesuwny.

Projekt wykorzystuje **GHDL** do symulacji oraz **GTKWave** do podglądu przebiegów.