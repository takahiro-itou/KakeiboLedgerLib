
##----------------------------------------------------------------
##
##    モジュールの設定。
##

set(module_dir_name     "Binary")
set(module_title        "Binary")

Include (${common_cmake_dir}/BuildCommon/ConfigModule.cmake)
Include (${common_cmake_dir}/BuildCommon/ConfigTarget.cmake)


##----------------------------------------------------------------
##
##    リンクするライブラリのリスト。
##

set(common_libs
        ${project_name}-${libraries_target_prefix}DocCls
)


##----------------------------------------------------------------
##
##    生成するバイナリとソースファイルのリスト。
##

add_executable(BookViewer  BookViewer.cpp)
target_link_libraries(BookViewer    ${common_libs})

