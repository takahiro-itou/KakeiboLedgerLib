
##----------------------------------------------------------------
##
##    モジュールの設定。
##

set(module_dir_name     "Common")
set(module_title        "Common")

Include (${common_cmake_dir}/BuildCommon/ConfigModule.cmake)
Include (${common_cmake_dir}/BuildCommon/ConfigTarget.cmake)


##----------------------------------------------------------------
##
##    ソースファイルとヘッダファイルのリスト。
##

set(library_source_files
        DateTimeFormat.cpp
        DecimalCurrency.cpp
        TextParser.cpp
)

set(inclib_header_files
        ${inclib_source_dir}/AccountsProject.h
        ${inclib_source_dir}/AccountsTypes.h
        ${inclib_source_dir}/BookInterface.h
        ${inclib_source_dir}/DateTimeFormat.h
        ${inclib_source_dir}/DecimalCurrency.h
        ${inclib_source_dir}/EnumBitFlag.h
        ${inclib_source_dir}/StrictTypes.h
        ${inclib_source_dir}/StrictTypes.inl
        ${inclib_source_dir}/StrictVector.h
        ${inclib_source_dir}/StrictVector.inl
        ${inclib_source_dir}/TextParser.h
)


##----------------------------------------------------------------
##
##    ビルドとインストールの設定。
##

Include (${common_cmake_dir}/BuildCommon/BuildLib.cmake)
Include (${common_cmake_dir}/BuildCommon/Install.cmake)


##----------------------------------------------------------------
##
##    テストの設定。
##

Add_SubDirectory (Tests)
