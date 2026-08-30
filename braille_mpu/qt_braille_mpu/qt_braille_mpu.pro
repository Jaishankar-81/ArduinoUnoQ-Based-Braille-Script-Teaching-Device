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
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp
INCLUDEPATH += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/build/bin
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/build/bin/RootSignalClass.h
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/build/bin/sim_compiler_definitions.h
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/build/bin/sim_struct_defs.h
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/build/bin/sim_target.h
HEADERS += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp/ImageSourceFile20108798_3371185468.h
HEADERS += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp/SpeechToText2893122310_1032703759.h
HEADERS += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp/TargetHwSerialSimPanel1022631548_4114714355.h
HEADERS += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp/TextToSpeechProc4113158369_2729245702.h
INCLUDEPATH += D:/arduino/packs/EigenARM
INCLUDEPATH += D:/arduino/packs/opencv
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mpu/uno_q
INCLUDEPATH += D:/arduino/hardware/arduino_sbc/mpu/uno_q/../common
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_rp/casp_lnx
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_rpo/casp_rudio
INCLUDEPATH += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/blocks/braille_test_blk/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/ImageAndVoice/TextToSpeechProc/src
INCLUDEPATH += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/blocks/braille_write_blk/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/ImageAndVoice/AudioInput/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/ImageAndVoice/SpeechToText/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Hardware/Communication/Serial_SP/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Sources/ImageSourceFile/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_fg
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src/containers
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_rp
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_rpo
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/source/src_usr
INCLUDEPATH += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/build/bin
INCLUDEPATH += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp
HEADERS += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Hardware/Communication/Serial_SP/src/TargetHwSerialSimPanel1022631548.h
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/blocks/braille_test_blk/src/Braille_test_blk2172786367.h
HEADERS += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/ImageAndVoice/TextToSpeechProc/src/TextToSpeechProc4113158369.h
HEADERS += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/blocks/braille_write_blk/src/Braille_write_blk2470293611.h
HEADERS += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/ImageAndVoice/AudioInput/src/AudioInput851354060.h
HEADERS += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/ImageAndVoice/SpeechToText/src/SpeechToText2893122310.h
HEADERS += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/Sources/ImageSourceFile/src/ImageSourceFile20108798.h

SOURCES += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp/ImageSourceFile20108798_3371185468.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp/SpeechToText2893122310_1032703759.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp/TargetHwSerialSimPanel1022631548_4114714355.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/build/uymzyxc2ntg5mqa4mdi5ngcxndywnqa1odg2oauzmtkzmgcwodk2kxmti1q2mjkxoq_build_tmp/TextToSpeechProc4113158369_2729245702.cpp
SOURCES += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/build/bin/RootSignalClass.cpp
SOURCES += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/blocks/braille_test_blk/src/Braille_test_blk2172786367.cpp
SOURCES += C:/Users/AL/Desktop/jai-braille_project/braille_mpu/blocks/braille_write_blk/src/Braille_write_blk2470293611.cpp
SOURCES += D:/casp_sc/casp_deploy/CASP/blocks/CASPBlocks/ImageAndVoice/AudioInput/src/AudioInput851354060.cpp


