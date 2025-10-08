cmake_minimum_required(VERSION 3.16)

project(TLed VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(QML_IMPORT_PATH ${CMAKE_CURRENT_SOURCE_DIR} CACHE STRING "Import")

find_package(Qt6 REQUIRED COMPONENTS Quick Widgets ShaderTools)

qt_standard_project_setup(REQUIRES 6.9)

qt_add_qml_module(libtled
    URI TLed
    VERSION 1.0
    QML_FILES
        TLed.qml
    SOURCES
        TLedAbstract.h TLedAbstract.cpp
    OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/TLed
    OUTPUT_TARGETS out_targets_var
)

qt_add_shaders(libtled "libtled_shaders"
    PREFIX
        "/shaders"
    FILES
        led.frag
)

target_link_libraries(libtled
    PRIVATE Qt6::Quick
)

install(TARGETS libtled libtledplugin ${out_targets_var}
    EXPORT libtledTargets
    LIBRARY DESTINATION lib
    ARCHIVE DESTINATION lib
    RUNTIME DESTINATION bin
)

install(EXPORT libtledTargets
    FILE TLedTargets.cmake
    NAMESPACE TLed::
    DESTINATION lib/cmake/TLed
)

# install the package config file
include(CMakePackageConfigHelpers)
configure_package_config_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/Config.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/TLedConfig.cmake"
    INSTALL_DESTINATION lib/cmake/TLed
)

# install the target file
install(FILES
    "${CMAKE_CURRENT_BINARY_DIR}/TLedConfig.cmake"
    DESTINATION lib/cmake/TLed
)

install(FILES
    "${CMAKE_CURRENT_SOURCE_DIR}/TLed/qmldir"
    "${CMAKE_CURRENT_SOURCE_DIR}/TLed/libtled.qmltypes"
    "${CMAKE_CURRENT_SOURCE_DIR}/TLed/libtledplugin.dll"
    DESTINATION TLed
)




qt_add_executable(main
    main.cpp
)

qt_add_resources(main "XXX"
    PREFIX /
    FILES
        Main.qml
)

target_link_libraries(main
    PRIVATE Qt6::Quick Qt6::Widgets libtled
)
