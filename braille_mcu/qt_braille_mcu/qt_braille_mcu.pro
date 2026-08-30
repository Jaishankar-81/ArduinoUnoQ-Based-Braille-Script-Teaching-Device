QT -= core gui

TARGET = simcode
TEMPLATE = lib
CONFIG += shared
DEFINES += #SIMCODE_LIBRARY #dont enable this

DEPLOY_PATH = D:/casp_sc/casp_deploy/CASP

INCLUDEPATH += $$DEPLOY_PATH/source/src
INCLUDEPATH += $$DEPLOY_PATH/source/src_fg
INCLUDEPATH += $$DEPLOY_PATH/source/src_py
INCLUDEPATH += $$DEPLOY_PATH/source/src_rp
INCLUDEPATH += $$DEPLOY_PATH/source/src_rpo
INCLUDEPATH += $$DEPLOY_PATH/source/src_usr
INCLUDEPATH += $$DEPLOY_PATH/packs/Eigen

SOURCES += \
    $$DEPLOY_PATH/source/src/*.cpp \
    $$DEPLOY_PATH/source/src/containers/*.cpp \
    $$DEPLOY_PATH/source/src_fg/*.cpp \
    $$DEPLOY_PATH/source/src_py/*.cpp \
    $$DEPLOY_PATH/source/src_rp/casp_gpio/*.cpp \
    $$DEPLOY_PATH/source/src_rp/gen/*.cpp \
    $$DEPLOY_PATH/source/src_rp/sp/*.cpp \
    $$DEPLOY_PATH/source/src_rp/sd/*.cpp \
    $$DEPLOY_PATH/source/src_rp/thw/*.cpp \
    $$DEPLOY_PATH/source/src_usr/*.cpp

HEADERS += \
    $$DEPLOY_PATH/source/src/*.h \
    $$DEPLOY_PATH/source/src/containers/*.h \
    $$DEPLOY_PATH/source/src_fg/*.h \
    $$DEPLOY_PATH/source/src_py/*.h \
    $$DEPLOY_PATH/source/src_rp/casp_gpio/*.h \
    $$DEPLOY_PATH/source/src_rp/gen/*.h \
    $$DEPLOY_PATH/source/src_rp/sp/*.h \
    $$DEPLOY_PATH/source/src_rp/sd/*.h \
    $$DEPLOY_PATH/source/src_rp/thw/*.h \
    $$DEPLOY_PATH/source/src_usr/*.h

win32 {
    LIBS += -L$$DEPLOY_PATH/bin_win/lib/ -llibsimrt
}
linux {
    LIBS += -L$$DEPLOY_PATH/bin_lnx/lib/ -lsimrt
    #LIBS += -L$$DEPLOY_PATH/bin_lnx/lib/ -lavio
    #LIBS += -L$$DEPLOY_PATH/bin_lnx/lib/ -llibsimsrc
}
mac {
    LIBS += -L$$DEPLOY_PATH/MacOS/lib/ -lsimrt
    #LIBS += -L$$DEPLOY_PATH/bin_lnx/lib/ -lavio
    #LIBS += -L$$DEPLOY_PATH/bin_lnx/lib/ -llibsimsrc
}

unix {
    #target.path = /usr/lib
    #INSTALLS += target
}

DISTFILES += \
    $$DEPLOY_PATH/packs/Eigen/Eigen/CMakeLists.txt

###CASP
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp
INCLUDEPATH += C:/Users/AL/Desktop/jai-braille_project/braille_mcu/build/bin
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mcu/build/bin/RootSignalClass.h
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mcu/build/bin/sim_compiler_definitions.h
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mcu/build/bin/sim_struct_defs.h
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mcu/build/bin/sim_target.h
HEADERS += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp/ArduinoLedMatrix3244323108_352234162.h
HEADERS += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp/PulseGenerator212657893_2160242545.h
HEADERS += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp/PulseGenerator212657893_697522842.h
HEADERS += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp/TargetHw_Serial83821083_3665056754.h
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/casp
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/SrcWrapper/inc/LL
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/SrcWrapper/inc
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Drivers/STM32U5xx_HAL_Driver/Inc/Legacy
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Drivers/STM32U5xx_HAL_Driver/Inc
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Drivers/CMSIS/Device/ST/STM32U5xx/Include
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/USBDevice/inc
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Middlewares/ST/STM32_USB_Device_Library/Core/Inc
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/VirtIO/inc
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Middlewares/OpenAMP
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Middlewares/OpenAMP/open-amp/lib/include
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Middlewares/OpenAMP/libmetal/lib/include
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Middlewares/OpenAMP/virtual_driver
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/CMSIS/CMSIS/Core/Include
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Drivers/CMSIS/Device/ST/STM32U5xx/Source/Templates/gcc
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/CMSIS_DSP/Include
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/CMSIS_DSP/PrivateInclude
INCLUDEPATH += D:/arduino/packs/EigenARM
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/cores/arduino/avr
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/cores/arduino/stm32
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/cores/arduino
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/STM32U5xx
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/system/Drivers/STM32U5xx_HAL_Driver/Src
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/variants/STM32U5xx/U575A(G-I)IxQ_U585AIIxQ
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/SrcWrapper/src/HAL
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/SrcWrapper/src/LL
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/SrcWrapper/src/stm32
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/SrcWrapper/src
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/EEPROM/src/utility
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/EEPROM/src
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/Servo/src/stm32
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/Servo/src
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/SPI/src/utility
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/SPI/src
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/Wire/src/utility
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/Wire/src
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/Arduino_LED_Matrix/src
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mcu/uno_q/libraries/ArduinoGraphics/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Sources/PulseGenerator/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_rp/thw
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Hardware/GPIO/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Hardware/Communication/Serial_NSP/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Hardware/Display/ArduinoLedMatrix/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_fg
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src/containers
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_rp
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_rpo
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_usr
INCLUDEPATH += C:/Users/AL/Desktop/jai-braille_project/braille_mcu/build/bin
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp
HEADERS += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Sources/PulseGenerator/src/PulseGenerator212657893.h
HEADERS += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Hardware/GPIO/src/TargetHw_IO863344046.h
HEADERS += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Hardware/Communication/Serial_NSP/src/TargetHw_Serial83821083.h
HEADERS += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Hardware/Display/ArduinoLedMatrix/src/ArduinoLedMatrix3244323108.h

SOURCES += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp/ArduinoLedMatrix3244323108_352234162.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp/PulseGenerator212657893_2160242545.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp/PulseGenerator212657893_697522842.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/build/i3mjg1a3nzk1nqc0mzy2nguwnjm5mam3mte3nwcxnzk0mweyotu4q3nzc1oacwmjc5mw_build_tmp/TargetHw_Serial83821083_3665056754.cpp
SOURCES += C:/Users/AL/Desktop/jai-braille_project/braille_mcu/build/bin/RootSignalClass.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/source/src_rp/thw/casp_thw_helper.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/source/src_rp/thw/serial_sp.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Hardware/GPIO/src/TargetHw_IO863344046.cpp


