
##----------------------------------------------------------------
##
##    モジュールの設定。
##

set(module_dir_name     "DocCls")
set(module_title        "DocCls")

Include (${common_cmake_dir}/BuildCommon/ConfigModule.cmake)
Include (${common_cmake_dir}/BuildCommon/ConfigTarget.cmake)


##----------------------------------------------------------------
##
##    ソースファイルとヘッダファイルのリスト。
##

set(library_source_files
        BookCategory.cpp
        BookDocument.cpp
        CategoryManager.cpp
        PurchasedGoods.cpp
        ReceiptEntriesChunk.cpp
        ReceiptInfo.cpp
        StringTable.cpp
)

set(inclib_header_files
        ${inclib_source_dir}/BookCategory.h
        ${inclib_source_dir}/BookDocument.h
        ${inclib_source_dir}/CategoryManager.h
        ${inclib_source_dir}/PurchasedGoods.h
        ${inclib_source_dir}/ReceiptEntriesChunk.h
        ${inclib_source_dir}/ReceiptInfo.h
        ${inclib_source_dir}/StringTable.h
)

set(module_needs_libraries
        ${project_target_prefix}Common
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
