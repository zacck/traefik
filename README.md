# System Verilog State machines and Submodules 


## Initial state machine functionality

Init starts with timer set to default time and cnt_flash set to FLASH_TIME
We use a shift register to set the timer value, push 0 or 1 
While in countdown we decrement on strobe signals
If done fill LED with  FLASH_BIT value  by concatenation and reduce cnt_flash on each strobe


## Debounce Module

Buttons are finicky sometimes they are pressed, sometimes they are not. Really this introduces one
to [crossing clock domains](https://semiwiki.com/eda/aldec/7344-clock-domain-crossing-in-fpga/) and setup and hold issues.
In the end to handle this we have to do some synchronization and the way that is handled here is my introducing a deboucncer
what this does it is introduces a delay so that we read the button only once when pressed.

- https://www.icdesigntips.com/2020/12/two-ff-synchronizer-explained.html




