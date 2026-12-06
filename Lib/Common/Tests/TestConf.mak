
##
##    List of Tests.
##

extra_tests             =
TESTS                   =  \
        AccountsProjectTest     \
        DateTimeFormatTest      \
        DecimalCurrencyTest     \
        EnumBitFlagTest         \
        StrictTypesTest         \
        StrictVectorTest        \
        TextParserTest          \
        ${extra_tests}

##
##    Test Configurations.
##

target_testee_library       +=  -lhabCommon

dist_noinst_data_files      +=
dist_noinst_header_files    +=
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

AccountsProjectTest_SOURCES     =  AccountsProjectTest.cpp
DateTimeFormatTest_SOURCES      =  DateTimeFormatTest.cpp
DecimalCurrencyTest_SOURCES     =  DecimalCurrencyTest.cpp
EnumBitFlagTest_SOURCES         =  EnumBitFlagTest.cpp
StrictTypesTest_SOURCES         =  StrictTypesTest.cpp
StrictVectorTest_SOURCES        =  StrictVectorTest.cpp
TextParserTest_SOURCES          =  TextParserTest.cpp

