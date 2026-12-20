## How it works

An 8-bit, four-entry asynchronous FIFO transfers data between independent write and read clocks. Registered Gray pointers cross clock domains through two-stage synchronizers. Full and empty flags are registered in their local domains. Writes when full and reads when empty are ignored. The output holds the last accepted read value. Reset clears pointers and output, not the storage array. Both domains share reset with local synchronized release.

## How to test

Use clk as write clock and uio[0] as read clock. Initial target is 1 MHz for both clocks. UI is write data; UO is registered read data. UIO[1] enables writes and UIO[2] enables reads; UIO[3] is full and UIO[4] is empty (configure external pins as inputs for these outputs). Keep ena high and stable during use. Assert rst_n low, release it, and run both clocks for at least five cycles before traffic. Supply stable data and write enable before a write rising edge, only when full is low. Assert read enable before a read rising edge, only when empty is low; sample output after the edge. Fill four entries, attempt a fifth, then read and compare each entry in order. Allow several destination clock cycles for flags to reflect remote activity. Reset both domains before reuse. No independent reset of one domain is supported.

## External hardware

Tiny Tapeout demo board and an independent external read clock source at compatible logic levels. Do not drive FULL or EMPTY externally.

## Credits
We gratefully acknowledge the Center of Excellence (CoE) in Integrated Circuits and Systems (ICAS) and the Department of Electronics and Communication Engineering (ECE) for providing the necessary resources and guidance.

Special thanks to Dr. H V Ravish Aradhya (HoD - ECE), Dr. K R Usha Rani (Associate Dean - PG), Dr. K. S. Geetha (Vice Principal) and Dr. K. N. Subramanya (Principal) for their constant encouragement and support in facilitating this Tiny Tapeout SKY26e submission.
