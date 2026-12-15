cmake_minimum_required(VERSION 3.21)
project(TVBabushka VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 6.8 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(tvbabushka
    src/main.cpp
)

qt_add_qml_module(tvbabushka
    URI TVBabushka
    VERSION 1.0
    QML_FILES
        qml/Main.qml
)

target_link_libraries(tvbabushka
    PRIVATE
        Qt6::Quick
        Qt6::QuickControls2
)

set_target_properties(tvbabushka PROPERTIES
    QT_ANDROID_PACKAGE_NAME "com.s1nnrockk.tvbabushka"
    QT_ANDROID_APP_NAME "ТВ Бабушка"
    QT_ANDROID_VERSION_CODE 1
    QT_ANDROID_VERSION_NAME "1.0"
    QT_ANDROID_MIN_SDK_VERSION 23
    QT_ANDROID_TARGET_SDK_VERSION 35
)
