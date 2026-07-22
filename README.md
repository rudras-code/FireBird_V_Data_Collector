# SRdatacollector

## Description

A MATLAB Graphical User Interface (GUI) engineered for synchronous serial data acquisition.

## Prerequisites

* MATLAB environment.
* Associated `SRdatacollector.fig` file.
* Hardware establishing a valid serial communications port (COM).

## Operation

1. Execute the `SRdatacollector` function within the MATLAB command line interface.
2. Designate the target COM port utilizing the primary listbox interface.
3. Engage the toggle button to initialize the serial connection (Baud Rate: 9600) and commence iterative data polling.
4. Disengage the toggle button to close the serial port and terminate the routine.

## Output Structure

Upon deliberate termination of the data collection routine, the accumulated numerical data array is automatically serialized and written to the current working directory as a binary workspace file designated `Test.mat`.
