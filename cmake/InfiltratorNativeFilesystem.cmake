# SPDX-License-Identifier: GPL-3.0-or-later

# Every standalone Infiltrator package establishes the same native directory
# contract. Product binaries own their files; these shared directories are
# structural and may be present before InfiltratorOS itself is installed.
function(infiltrator_install_native_filesystem_skeleton)
    if(NOT CMAKE_SYSTEM_NAME STREQUAL "Linux")
        return()
    endif()

    install(CODE [=[
        set(_infiltrator_root "$ENV{DESTDIR}")
        foreach(_infiltrator_directory IN ITEMS
            "/System/Commands"
            "/System/Devices"
            "/System/Installation"
            "/System/Kernel/Firmware"
            "/System/Preferences"
            "/System/Libraries/Archives"
            "/System/Libraries/Audio"
            "/System/Libraries/Calendars"
            "/System/Libraries/Clocks"
            "/System/Libraries/Documents"
            "/System/Libraries/Filesystems"
            "/System/Libraries/Images"
            "/System/Libraries/Interface"
            "/System/Libraries/Video"
            "/System/Resources/Fonts"
            "/System/Resources/Icons"
            "/System/Resources/Locales"
            "/System/Resources/Themes"
            "/System/Resources/Manuals/Calendars"
            "/System/Resources/Manuals/Clocks"
            "/System/Resources/Manuals/Filesystems"
            "/System/Resources/Manuals/Programs"
            "/Programs"
            "/Users"
            "/Volumes"
            "/Temporary")
            file(MAKE_DIRECTORY "${_infiltrator_root}${_infiltrator_directory}")
        endforeach()
    ]=])
endfunction()
