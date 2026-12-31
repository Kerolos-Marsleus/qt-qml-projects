cmake_minimum_required(VERSION 3.16)

project(IVI VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

set_source_files_properties(Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)


find_package(Qt6 REQUIRED COMPONENTS Quick Location Positioning)
qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appIVI
    main.cpp
)

qt_add_qml_module(appIVI
    URI IVI
    QML_FILES
        Main.qml
        Theme.qml
        TopBar.qml
        Card.qml
        MediaCard.qml
        IconButton.qml
        HvacCard.qml
        ToggleButton.qml
        ThermostatDial.qml
        MapCard.qml
    RESOURCES
        icons/bluetooth.svg     icons/wifi.svg          icons/volume-2.svg
        icons/user.svg          icons/chevron-down.svg  icons/chevron-right.svg
        icons/map-pin.svg       icons/radio.svg         icons/snowflake.svg
        icons/plus.svg          icons/minus.svg
        icons/skip-back.svg     icons/play.svg          icons/pause.svg
        icons/skip-forward.svg
        icons/house.svg         icons/navigation.svg    icons/music.svg
        icons/phone.svg         icons/settings.svg
        icons/house-active.svg  icons/navigation-active.svg  icons/music-active.svg
        icons/phone-active.svg  icons/settings-active.svg
        icons/play-active.svg   icons/pause-active.svg
        icons/fan.svg           icons/refresh-cw.svg
        icons/car-front.svg     icons/locate-fixed.svg
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appIVI PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appIVI
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appIVI
    PRIVATE Qt6::Quick Qt6::Location Qt6::Positioning
)
install(TARGETS appIVI
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
