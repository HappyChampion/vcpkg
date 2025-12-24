vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO yanyiwu/cppjieba
    REF b3602bef7d1f67521a61788a74fb5801a0e62cd3
    SHA512 b0a914cceabe80f00c827103ec0bb1f2dc54fd5ac7e5906880501289cac3489087655cbdfb65a93977c3ef9f92df23251b97e02cf39c99e7364f2925f8e8fcdc
    HEAD_REF master
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DCMAKE_CXX_STANDARD=17
        -DCPPJIEBA_TOP_LEVEL_PROJECT=OFF
)

# Header-only library: install only, no compilation artifacts to relocate.
vcpkg_cmake_install()

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")

file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/lib"
    "${CURRENT_PACKAGES_DIR}/debug"
)
