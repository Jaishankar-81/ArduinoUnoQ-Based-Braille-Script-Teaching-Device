# update version numbers in below paths to the actual versions on your device before running this file

/home/arduino/.arduino15/packages/arduino/tools/remoteocd/0.1.1/remoteocd upload --adb-path "/home/arduino/.arduino15/packages/arduino/tools/adb/32.0.0/adb" -s "{upload.port.properties.serialNumber}" -f "$PWD/flash_bootloader.cfg" --verbose simcode.bin
