
##
##    List of Tests.
##

extra_tests             =
TESTS                   =  \
        BookCategoryTest           \
        BookDocumentTest           \
        CategoryManagerTest        \
        PurchasedGoodsTest         \
        ReceiptEntriesChunkTest    \
        ReceiptInfoTest            \
        StringTableTest            \
        ${extra_tests}
##
##    Test Configurations.
##

target_testee_library       +=  -lhabDocCls

dist_noinst_data_files      +=
dist_noinst_header_files    +=  \
        SetupTestData.inl

extra_test_drivers          +=
library_test_drivers        +=
source_test_drivers         +=

##
##    Compile and Link Options.
##

test_cppflags_common        +=
test_ldflags_common         +=

##
##    Test Programs.
##

BookCategoryTest_SOURCES         =  BookCategoryTest.cpp
BookDocumentTest_SOURCES         =  BookDocumentTest.cpp
CategoryManagerTest_SOURCES      =  CategoryManagerTest.cpp
PurchasedGoodsTest_SOURCES       =  PurchasedGoodsTest.cpp
ReceiptEntriesChunkTest_SOURCES  =  ReceiptEntriesChunkTest.cpp
ReceiptInfoTest_SOURCES          =  ReceiptInfoTest.cpp
StringTableTest_SOURCES          =  StringTableTest.cpp

