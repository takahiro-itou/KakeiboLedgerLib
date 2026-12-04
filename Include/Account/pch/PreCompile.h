//  -*-  coding: utf-8-with-signature-unix; mode: c++  -*-  //
/*************************************************************************
**                                                                      **
**                  ---   Kakeibo Ledger Project   ---                  **
**                                                                      **
**          Copyright (C), 2017-2026, Takahiro Itou                     **
**          All Rights Reserved.                                        **
**                                                                      **
**          License: (See COPYING and LICENSE files)                    **
**          GNU Affero General Public License (AGPL) version 3,         **
**          or (at your option) any later version.                      **
**                                                                      **
*************************************************************************/

/**
**      Pre-Compiled Header File.
**
**      @file       pch/PreCompile.h
**/

#if !defined( HACORE_PCH_INCLUDED_PRE_COMPILE_H )
#    define   HACORE_PCH_INCLUDED_PRE_COMPILE_H


#if !defined( HACORE_SYS_INCLUDED_CSTDINT )
#    include    <cstdint>
#    define   HACORE_SYS_INCLUDED_CSTDINT
#endif

#if !defined( HACORE_SYS_INCLUDED_IOSFWD )
#    include    <iosfwd>
#    define   HACORE_SYS_INCLUDED_IOSFWD
#endif

#if !defined( HACORE_SYS_INCLUDED_STDDEF_H )
#    include    <stddef.h>
#    define   HACORE_SYS_INCLUDED_STDDEF_H
#endif


#if !defined( HACORE_COMMON_INCLUDED_ACCOUTNS_TYPES_H )
#    include    "Account/Common/AccountsTypes.h"
#endif


#endif
