
##----------------------------------------------------------------
##
##    Package Configurations.
##    パッケージ設定。
##

##
##    要求するツールのバージョンを指定する。
##

cmake_minimum_required(VERSION  3.5...4.4)

##
##    パッケージの情報を指定する。
##

set(project_name        HouseholdAccounts)
set(serial              "0.0.0")

project(${project_name}     VERSION  1.0.0)


##
##    共通の .cmake ファイルの置いてある場所。
##

set(common_cmake_dir        "${PROJECT_SOURCE_DIR}/.CMake")

##
##    ターゲットシステムを判定
##

Include (${common_cmake_dir}/TargetSystem.cmake)


##----------------------------------------------------------------
##
##    プロジェクトの基本設定。
##

##
##    デフォルトのビルドオプション。
##

Include (${common_cmake_dir}/DefaultBuildOptions.cmake)

##
##    Project Name Space.
##

set(HOUSEHOLD_ACCOUNTS_CNF_NAMESPACE    HABook)


##----------------------------------------------------------------
##
##    ディレクトリ名。
##

set(inctop_dir_name         "Include")
set(bintop_dir_name         "Bin")
set(libtop_dir_name         "Lib")
set(incpkg_dir_name         "Account")

Include (${common_cmake_dir}/ConfigDirectory.cmake)


##----------------------------------------------------------------
##
##    ビルド環境の検査。
##

##
##    Check Programs.
##

##
##    Check Header Files.
##

##
##    Check Libraries.
##

##
##    Check Types.
##

##
##    Check Extra Compiler/Linker Options.
##

Include (${common_cmake_dir}/Checks/EnableCxx11.cmake)

Include (${common_cmake_dir}/Checks/ConstExpr.cmake)
Include (${common_cmake_dir}/Checks/NullPtr.cmake)
Include (${common_cmake_dir}/Checks/Override.cmake)
Include (${common_cmake_dir}/Checks/StaticAssert.cmake)
Include (${common_cmake_dir}/Checks/RightValueReference.cmake)
Include (${common_cmake_dir}/Checks/DefaultDeclarations.cmake)


##
##    ターゲット名
##

set(LIBRARIES_TARGET_PREFIX     hac)


##----------------------------------------------------------------
##
##    Additional Packages.
##    外部ライブラリ。
##

set(CMAKE_MODULE_PATH
    ${CMAKE_MODULE_PATH}  ${COMMON_CMAKE_DIR}/Modules
)

Find_Package (CppUnit)

##----------------------------------------------------------------
##
##    設定を書き込んだファイルを生成。
##

configure_file(
    "${incpkg_source_dir}/.Config/ConfiguredProject.h.in"
    "${incpkg_binary_dir}/.Config/ConfiguredProject.h"
)

configure_file(
    "${incpkg_source_dir}/.Config/Config.h.cmake.in"
    "${incpkg_binary_dir}/.Config/.${PROJECT_NAME}.Config.h"
)

##----------------------------------------------------------------
##
##    パッケージコンフィグレーション。
##

configure_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/${PROJECT_NAME}Config.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
    @ONLY
)

install(FILES   "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
        DESTINATION  .
)

##----------------------------------------------------------------
##
##    サブディレクトリの追加。
##

Add_SubDirectory (Lib)
Add_SubDirectory (Bin)
