cmake_minimum_required(VERSION 3.16)

project(SmartHome VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appSmartHome
    main.cpp
)

# Singletons: one shared instance for the whole app
set_source_files_properties(Theme.qml    PROPERTIES QT_QML_SINGLETON_TYPE TRUE)
set_source_files_properties(AppState.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(appSmartHome
    URI SmartHome
    QML_FILES
        Main.qml
        Theme.qml
        AppState.qml
        components/Icon.qml
        components/Card.qml
        components/NavButton.qml
        components/Sidebar.qml
        components/HeaderBar.qml
        components/SceneButton.qml
        components/ToggleSwitch.qml
        components/DeviceTile.qml
        components/IconButton.qml
        components/SegmentedControl.qml
        components/ThermostatDial.qml
        components/StatTile.qml
        components/BarChart.qml
        pages/HomePage.qml
        pages/RoomCard.qml
        pages/ClimateCard.qml
        pages/SecurityCard.qml
        pages/EnergyCard.qml
        pages/PlaceholderPage.qml
    RESOURCES
        fonts/lucide.ttf
        SOURCES backend/climatecontroller.h backend/climatecontroller.cpp
        backend/home.h backend/home.cpp
        backend/temperaturesimulator.h backend/temperaturesimulator.cpp
        backend/securitycontroller.h backend/securitycontroller.cpp
    backend/energycontroller.h backend/energycontroller.cpp
    backend/devicemodel.h backend/devicemodel.cpp
)
target_include_directories(appSmartHome PRIVATE backend)
# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appSmartHome PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appSmartHome
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appSmartHome
    PRIVATE Qt6::Quick
)

install(TARGETS appSmartHome
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
