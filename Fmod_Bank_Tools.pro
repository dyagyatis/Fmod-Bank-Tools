QT       += core gui

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++17

QMAKE_TARGET_COPYRIGHT = "\251 Wouldy Mods 2026"
VERSION = 2.2.3.24
DEFINES += APP_VERSION=\\\"2.2.3.24\\\"

INCLUDEPATH += $$PWD/include

unix {
    LIBS += -L$$PWD/lib/linux -lfmod -lfsbank
    QMAKE_LFLAGS += -Wl,-rpath,\'\$$ORIGIN/lib\'
}

win32 {
    LIBS += -L$$PWD/lib/win -lfmod_vc -lfsbank_vc
    RC_ICONS = resource/fmod_bank_tools.ico
}

SOURCES += \
    about.cpp \
    bank_extract.cpp \
    extract_worker.cpp \
    fileio.cpp \
    global_errors.cpp \
    main.cpp \
    mainwindow.cpp \
    rebuild_worker.cpp \
    settings.cpp

HEADERS += \
    about.h \
    bank_extract.h \
    extract_worker.h \
    fileio.h \
    global_errors.h \
    mainwindow.h \
    rebuild_worker.h \
    settings.h

FORMS += \
    about.ui \
    mainwindow.ui \
    settings.ui

qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

RESOURCES += \
    rc.qrc
