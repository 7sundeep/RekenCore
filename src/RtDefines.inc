// RekenTest common defines include file

{$IFDEF HAS_UNIT_PNGIMAGE}{$MESSAGE ERROR 'Only jedi.inc should set HAS_UNIT_PNGIMAGE'}{$ENDIF}
{$IFDEF HAS_UNIT_SYSTEM_UITYPES}{$MESSAGE ERROR 'Only jedi.inc should set HAS_UNIT_SYSTEM_UITYPES'}{$ENDIF}
                                                                                                 
// JEDI.inc sets all Delphi version defines
// source: https://github.com/project-jedi/jedi/blob/master/jedi.inc
{$I ThirdParty\jedi.inc}

{$DEFINE BELOW_DELPHIXE}
{$IFDEF DELPHIXE_UP}                              
  {$UNDEF BELOW_DELPHIXE}
{$ENDIF}
{$IFDEF FPC}
  {$UNDEF BELOW_DELPHIXE}
{$ENDIF}

{$UNDEF DELPHI7FIXES}
{$IFDEF DELPHI7}
  // Include unit(s) in project to fix Delphi 7 issues
  {$DEFINE DELPHI7FIXES}
{$ENDIF}

// common delphi define
{$UNDEF DELPHI}
{$IFDEF DELPHI7_UP}
  {$DEFINE DELPHI}
{$ENDIF}
{$IFDEF DELPHI2010_UP}
  {$DEFINE DELPHI}
{$ENDIF}

// Component set
{$DEFINE COMPONENT_SET_VCL}   // use Borland's VCL
{.$DEFINE COMPONENT_SET_LCL}   // use Lazarus' LCL (set automatically when using FPC)

// DELPHIONLY_FOR_NOW is specifiec for code that works in Delphi but does not work correctly in Lazarus/FPC
// This define has the nature of marking TODOs and by giving it a name it can easily be located in the code
{$DEFINE DELPHIONLY_FOR_NOW}

{$IFDEF FPC}
  {$DEFINE COMPONENT_SET_LCL}
  {$UNDEF COMPONENT_SET_VCL}
  {$UNDEF DELPHIONLY_FOR_NOW}
   
  // $MODE DELPHI is declared in jedi.inc
   
  // the {$MODE} statement influences the default value of {$H}: 
  // a {$MODE DELPHI} directive implies a {$H+} statement, all other modes switch it off. 
  // As a result, you should always put {$H+} after a mode directive
  // http://www.freepascal.org/docs-html/prog/progsu23.html
  {$H+} 
{$ENDIF}

{$IFDEF IS_OPENSOURCE}
  {$MESSAGE ERROR 'IS_OPENSOURCE is defined by project. Only define IS_OPENSOURCE in RtDefines.inc/commandline_defines.inc'}
{$ENDIF}

{$UNDEF USE_SUPEROBJECT} // default only, can be overridden in commandline_defines.inc
{$DEFINE IS_OPENSOURCE} // default only, can be overridden in commandline_defines.inc
{$I commandline_defines.inc}

// Defines WINDOWSBIN and LINUXBIN are the result of an experiment with Kylix 3 and CrossKylix
// The code eventually compiled under Kylix 3 but I never got it to run in Linux.
// So these two defines are a relic of an experiment, the code does not compile anymore in Kylix with LINUXBIN defined
{$DEFINE WINDOWSBIN}
{$UNDEF LINUXBIN}

// Defines WINDOWSCOMPATIBLE and LINUXCOMPATIBLE are an attempt to save some of the work on the Kylix project
// LINUXCOMPATIBLE disables Windows specific code like Windows API calls
// The code should compile (as Windows binary) with LINUXCOMPATIBLE defined.
{$DEFINE WINDOWSCOMPATIBLE}
{$UNDEF LINUXCOMPATIBLE}

// always define LINUXPROJECT in a project, *not* here
{$IFDEF LINUXPROJECT}
  {$UNDEF WINDOWSBIN}
  {$DEFINE LINUXBIN}
  {$UNDEF WINDOWSCOMPATIBLE}
  {$DEFINE LINUXCOMPATIBLE}
{$ENDIF}

// Defines for classes/code level
// Use Delphi 7 as default

// Include MadBasic, used for retrieving Windows version only
{$DEFINE INCLUDE_MADSHI}

// Compile session reports as RTF, compiles reports as TXT when undefined
{$DEFINE INCLUDE_REPORT_AS_RTF}

// Set TPanel property ParentBackground to False (bug in XP/D7) 
{$DEFINE PARENTBACKGROUNDTOFALSE}

// Specifies if strings sent are terminated with #255 (c/s only)
{$DEFINE INCLUDE_IRPO_LINETERMINATOR}

// Use PowerArc compression code (c/s only)
{$DEFINE INCLUDE_POWERARC}
// Use BZip2 compression code (c/s only)
{$UNDEF INCLUDE_BZIP2}

// Defines for features
// Delphi 7 - defaults

// Include forms with custom border and gradient, include custom buttons (XiButton) and speedbuttons (SrColorButton)
{$DEFINE INCLUDE_SKIN}

// Include TBX/TB2K mainmenu, uses Delphi TMainMenu when undefined
{$DEFINE INCLUDE_TBX}

// Include code for client/server communication
{$DEFINE INCLUDE_CLIENTSERVER}

// Include demo for c/s in standalone version
{$DEFINE INCLUDE_CSDEMO}

// INCLUDE_FILEDOWNLOADER uses Win32 Internet Extensions (WinInet)
{$DEFINE INCLUDE_FILEDOWNLOADER}

// POC for student administration
{$UNDEF INCLUDE_STUDENTADMIN}

{$IFDEF DELPHI2010_UP}
  // D2010 code level
  {$DEFINE INCLUDE_MADSHI}
  {$DEFINE INCLUDE_REPORT_AS_RTF}

  // D2010 features
  {$DEFINE INCLUDE_SKIN}
  {$DEFINE INCLUDE_TBX}
  {$UNDEF INCLUDE_CLIENTSERVER}
  {$UNDEF INCLUDE_CSDEMO}
  {$DEFINE PARENTBACKGROUNDTOFALSE}
  {$DEFINE INCLUDE_FILEDOWNLOADER}
{$ENDIF}

{$IFDEF FPC}
  // lazarus/free pascal
  {$UNDEF INCLUDE_MADSHI}
  {$UNDEF INCLUDE_REPORT_AS_RTF}

  {$UNDEF INCLUDE_SKIN}
  {$UNDEF INCLUDE_TBX}
  {$UNDEF INCLUDE_CLIENTSERVER}
  {$UNDEF INCLUDE_CSDEMO}
  {$UNDEF PARENTBACKGROUNDTOFALSE}
  {$UNDEF INCLUDE_FILEDOWNLOADER}
{$ENDIF}

// IS_LITE_VERSION builds a basic application using standard Windows controls only 
{$UNDEF IS_LITE_VERSION}
{$IFDEF FPC}
  // FPC only compiles as Lite
  {$DEFINE IS_LITE_VERSION}
{$ENDIF}

// Higher Delpi versions and FPC use TFormatSettings
// Older Delphi versions use global chars in SysUtils
{$UNDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
{$IFDEF BELOW_DELPHIXE}
  {$DEFINE FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}
{$ENDIF}

{$UNDEF USE_SYSUTILS_FILEIO_METHODS}
{$IFDEF DELPHI}
  {$DEFINE USE_SYSUTILS_FILEIO_METHODS}
{$ENDIF}  
{$IFDEF LINUXCOMPATIBLE}
  {$DEFINE USE_SYSUTILS_FILEIO_METHODS}
{$ENDIF}  

{$IFDEF LINUXBIN}
  {$UNDEF WINDOWSCOMPATIBLE}
  {$DEFINE LINUXCOMPATIBLE}
{$ENDIF}
{$IF Defined(LINUXBIN) OR Defined(LINUXCOMPATIBLE)}
  // XiButton has lots of Windows messages, so dont use that for Linux
  {$UNDEF INCLUDE_SKIN}
  {$UNDEF INCLUDE_TBX}
  {$UNDEF INCLUDE_CLIENTSERVER}
  {$UNDEF INCLUDE_CSDEMO}
  {$DEFINE IS_LITE_VERSION}
{$IFEND}

{$IFDEF IS_OPENSOURCE}
  {$UNDEF INCLUDE_CLIENTSERVER}
  {$UNDEF INCLUDE_CSDEMO}
{$ENDIF}

// Include build of languagefiles, only for local builds, not for shipping version
{$UNDEF DEBUG_CREATE_LANGUAGEFILES}

{$IFDEF LINUXBIN}
  {$UNDEF DEBUG_CREATE_LANGUAGEFILES}
{$ENDIF}
{$IFDEF FPC}
  {$UNDEF DEBUG_CREATE_LANGUAGEFILES}
{$ENDIF}

{$IFDEF USE_SUPEROBJECT}
  // Define USE_SUPEROBJECT in commandline_defines.inc or project options only
{$ENDIF}  

{$IFDEF DEBUG_CREATE_LANGUAGEFILES}
  {$IFDEF INCLUDE_CLIENTSERVER}
    // override, only relevant for old code in unittests
    {$MESSAGE WARN 'Compiler directive USE_SUPEROBJECT forced on by DEBUG_CREATE_LANGUAGEFILES'}
    {$DEFINE USE_SUPEROBJECT}
  {$ENDIF INCLUDE_CLIENTSERVER}  
{$ENDIF DEBUG_CREATE_LANGUAGEFILES}

{$IFDEF IS_LITE_VERSION}
  {$UNDEF INCLUDE_SKIN}
  {$UNDEF INCLUDE_CLIENTSERVER}
  {$UNDEF INCLUDE_CSDEMO}
  {$UNDEF USE_SUPEROBJECT}
  {$UNDEF INCLUDE_TBX}
  {$UNDEF INCLUDE_FILEDOWNLOADER}
{$ENDIF}

// IS_UNITTEST is used to make sure that test units are never included in a release version
// only enable this define in a project, *not* here
{$IFDEF IS_UNITTEST}
// NB: do not include DEFINE or UNDEF IS_UNITTEST in this .inc file
  {$UNDEF DEBUG_CREATE_LANGUAGEFILESFILE}
{$ENDIF}

// only enable this define in a project, *not* here
{$IFDEF IS_WINDOWS_SERVICE}
  // used to indicate this is a service
  // NB: do not include DEFINE or UNDEF IS_WINDOWS_SERVICE in this .inc file
{$ENDIF}  

// Indicates if the code is a unittest project
// only enable this define in a project, *not* here
{$IFDEF IS_UNITTEST}
  // NB: do not include DEFINE or UNDEF IS_UNITTEST in this .inc file
{$ENDIF}

{$IFNDEF UNIT_CAN_BE_AUTO_FORMATTED}
//  {$MESSAGE HINT 'This unit needs code-formatting'}
{$ENDIF UNIT_CAN_BE_AUTO_FORMATTED}

// Debug: Generate random exceptions to test exception handling
{$UNDEF DEBUG_GENERATE_RANDOM_EXCEPTIONS}

// backwardcompatibility
{$IFDEF IS_UNITTEST}
  {$DEFINE ISUNITTEST}
{$ENDIF}  
{$IFDEF INCLUDE_SKIN}
  {$DEFINE INCLUDESKIN}
{$ENDIF}
{$IFDEF INCLUDE_TBX}
  {$DEFINE USE_TBX}
{$ENDIF}
{$IFDEF INCLUDE_REPORT_AS_RTF}
  {$DEFINE USE_TRICHEDIT}
{$ENDIF}
{$IFDEF IS_LITE_VERSION}
  {$DEFINE SMALLSIZEAPP}
{$ENDIF}  
{$IFDEF INCLUDE_MADSHI}
  {$DEFINE USE_MADSHI}
{$ENDIF}
{$IFDEF DELPHIONLY_FOR_NOW}
  {$DEFINE DELPHI_ONLY_FOR_NOW}
{$ENDIF}
{$IFDEF INCLUDE_POWERARC}
  {$DEFINE USE_POWERARC}
  {$DEFINE INCLUDE_POWERARC_UNITS}
{$ENDIF}
{$IFDEF INCLUDE_BZIP2}
  {$DEFINE USE_BZIP2}
{$ENDIF}
// obsolete, should be undefined
{$UNDEF SEPARATE_EXECUTABLES}


// validate: if some features are en/disabled, DEBUG_CREATE_LANGUAGEFILES can't be defined
{$IFDEF DEBUG_CREATE_LANGUAGEFILES}
  {$IFNDEF INCLUDE_CLIENTSERVER}-conflicting define-{$ENDIF}
  {$IFNDEF INCLUDE_CSDEMO}-conflicting define-{$ENDIF}
  {$IFDEF IS_LITE_VERSION}-conflicting define-{$ENDIF}
{$ENDIF}
// validate: open source
{$IFDEF IS_OPENSOURCE}
  {$IFDEF INCLUDE_CLIENTSERVER}{$MESSAGE ERROR 'Code specific for client/server is not included in this release'}{$ENDIF}
{$ENDIF}  
// validate
{$IFDEF DELPHI}{$IFDEF FPC}-conflicting define found or compiler not supported-{$ENDIF}{$ENDIF}
{$IFNDEF DELPHI}{$IFNDEF FPC}-conflicting define found or compiler not supported-{$ENDIF}{$ENDIF}
{$IFDEF FPC}{$IFDEF DELPHIONLY_FOR_NOW}-conflicting define found or compiler not supported-{$ENDIF}{$ENDIF}
{$IFDEF DELPHI}{$IFNDEF DELPHIONLY_FOR_NOW}-conflicting define found or compiler not supported-{$ENDIF}{$ENDIF}
{$IFDEF WINDOWSBIN}{$IFDEF LINUXBIN}-windows and linux cant be both defined-{$ENDIF}{$ENDIF}
{$IFNDEF WINDOWSBIN}{$IFNDEF LINUXBIN}-windows or linux must be defined-{$ENDIF}{$ENDIF}
{$IFDEF WINDOWSCOMPATIBLE}{$IFDEF LINUXCOMPATIBLE}{$MESSAGE ERROR 'Directives WINDOWSCOMPATIBLE and LINUXCOMPATIBLE are mutually exclusive, only one can be defined'}{$ENDIF}{$ENDIF}
{$IFNDEF WINDOWSCOMPATIBLE}{$IFNDEF LINUXCOMPATIBLE}{$MESSAGE ERROR 'Directives WINDOWSCOMPATIBLE and LINUXCOMPATIBLE are both undefined. One of them must be defined'}{$ENDIF}{$ENDIF}
{$IFNDEF LINUXCOMPATIBLE}{$IFDEF LINUXBIN}{$MESSAGE ERROR 'Directive LINUXCOMPATIBLE should be defined for Linux'}{$ENDIF}{$ENDIF}
{$IFDEF WINDOWSCOMPATIBLE}{$IFDEF LINUXBIN}{$MESSAGE ERROR 'Directive WINDOWSCOMPATIBLE should be undefined for Linux'}{$ENDIF}{$ENDIF}
{$IFDEF INCLUDE_SKIN}{$IFDEF LINUXCOMPATIBLE}{$MESSAGE ERROR 'Directive INCLUDESKIN cannot be defined when LINUXCOMPATIBLE is defined'}{$ENDIF}{$ENDIF}

{$IFDEF LINUXPROJECT}{$IFNDEF LINUXBIN}{$MESSAGE ERROR 'Directive LINUXBIN should be defined'}{$ENDIF}{$ENDIF}
{$IFDEF LINUXPROJECT}{$IFNDEF LINUXCOMPATIBLE}{$MESSAGE ERROR 'Directive LINUXCOMPATIBLE should be defined'}{$ENDIF}{$ENDIF}
{$IFDEF LINUXPROJECT}{$IFDEF WINDOWSBIN}{$MESSAGE ERROR 'Directive WINDOWSBIN should be undefined'}{$ENDIF}{$ENDIF}
{$IFDEF LINUXPROJECT}{$IFDEF WINDOWSCOMPATIBLE}{$MESSAGE ERROR 'Directive WINDOWSCOMPATIBLE should be undefined'}{$ENDIF}{$ENDIF}
{$IFDEF INCLUDE_POWERARC}{$IFDEF USE_BZIP2}-conflicting define found or compiler not supported-{$ENDIF}{$ENDIF}
{$IFNDEF INCLUDE_POWERARC}{$IFNDEF USE_BZIP2}-conflicting define found or compiler not supported-{$ENDIF}{$ENDIF}
{$IFDEF BELOW_DELPHIXE}{$IFDEF FPC}{$MESSAGE ERROR 'BELOW_DELPHIXE should not be defined for FPC'}{$ENDIF}{$ENDIF}
{$IFNDEF FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS}{$IFDEF BELOW_DELPHIXE}{$MESSAGE ERROR 'Directive FORMATSETTINGS_FOR_OLDER_DELPHI_VERSIONS should be defined for D7'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI7}{$IFNDEF DELPHI7FIXES}{$MESSAGE ERROR 'DELPHI7FIXES should be defined in D7'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI2006_UP}{$IFDEF DELPHI7FIXES}{$MESSAGE ERROR 'Conflicting directives found: DELPHI2006_UP and DELPHI7FIXES are both defined'}{$ENDIF}{$ENDIF}
{$IFDEF FPC}{$IFDEF DELPHI7FIXES}{$MESSAGE ERROR 'Conflicting directives found: FPC and DELPHI7FIXES are both defined'}{$ENDIF}{$ENDIF}
{$IFDEF IS_OPENSOURCE}
  {$IFDEF INCLUDE_CLIENTSERVER}-conflicting define-{$ENDIF}
  {$IFDEF INCLUDE_CSDEMO}-conflicting define-{$ENDIF}
{$ENDIF IS_OPENSOURCE}

// validate backwardscompatibility
{$IFNDEF IS_UNITTEST}{$IFDEF ISUNITTEST}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF IS_UNITTEST}{$IFNDEF ISUNITTEST}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF INCLUDE_SKIN}{$IFNDEF INCLUDESKIN}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFNDEF INCLUDE_SKIN}{$IFDEF INCLUDESKIN}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF INCLUDE_TBX}{$IFNDEF USE_TBX}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFNDEF INCLUDE_TBX}{$IFDEF USE_TBX}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF INCLUDE_REPORT_AS_RTF}{$IFNDEF USE_TRICHEDIT}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFNDEF INCLUDE_REPORT_AS_RTF}{$IFDEF USE_TRICHEDIT}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF IS_LITE_VERSION}{$IFNDEF SMALLSIZEAPP}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFNDEF IS_LITE_VERSION}{$IFDEF SMALLSIZEAPP}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF INCLUDE_MADSHI}{$IFNDEF USE_MADSHI}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFNDEF INCLUDE_MADSHI}{$IFDEF USE_MADSHI}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHIONLY_FOR_NOW}{$IFNDEF DELPHI_ONLY_FOR_NOW}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFNDEF DELPHIONLY_FOR_NOW}{$IFDEF DELPHI_ONLY_FOR_NOW}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF INCLUDE_POWERARC}{$IFNDEF INCLUDE_POWERARC_UNITS}-conflicting define found-{$ENDIF}{$ENDIF}
{$IFNDEF INCLUDE_POWERARC}{$IFDEF INCLUDE_POWERARC_UNITS}-conflicting define found-{$ENDIF}{$ENDIF}
{$IFDEF INCLUDE_POWERARC}{$IFNDEF INCLUDE_POWERARC_UNITS}-conflicting define found-{$ENDIF}{$ENDIF}
{$IFNDEF INCLUDE_POWERARC}{$IFDEF INCLUDE_POWERARC_UNITS}-conflicting define found-{$ENDIF}{$ENDIF}
{$IFDEF INCLUDE_BZIP2}{$IFNDEF USE_BZIP2}-conflicting define found-{$ENDIF}{$ENDIF}
{$IFNDEF INCLUDE_BZIP2}{$IFDEF USE_BZIP2}-conflicting define found-{$ENDIF}{$ENDIF}

// validate Delphi version numbering consistency
{$IFDEF DELPHI2006}{$IFDEF DELPHI7}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI2006_UP}{$IFDEF DELPHI7}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI2010}{$IFDEF DELPHI7}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI2010_UP}{$IFDEF DELPHI7}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI7}{$IFNDEF BELOW_DELPHIXE}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI20}{$IFDEF BELOW_DELPHIXE}{$MESSAGE ERROR 'Conflicting directives found'}{$ENDIF}{$ENDIF}

// validate jedi.inc
{$IFDEF VER150}{$IFNDEF DELPHI7}{$MESSAGE ERROR 'Jedi.inc should set DELPHI7'}{$ENDIF}{$ENDIF}
{$IFDEF VER180}{$IFNDEF VER185}{$IFNDEF DELPHI2006}{$MESSAGE ERROR 'Jedi.inc should set DELPHI2006'}{$ENDIF}{$ENDIF}{$ENDIF}
{$IFDEF VER210}{$IFNDEF DELPHI2010}{$MESSAGE ERROR 'Jedi.inc should set DELPHI2010'}{$ENDIF}{$ENDIF}
{$IFDEF VER230}{$IFNDEF DELPHIXE2}{$MESSAGE ERROR 'Jedi.inc should set DELPHIXE2'}{$ENDIF}{$ENDIF}
{$IFDEF VER270}{$IFNDEF DELPHIXE6}{$MESSAGE ERROR 'Jedi.inc should set DELPHIXE6'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI7}{$IFDEF HAS_UNIT_PNGIMAGE}{$MESSAGE ERROR 'Jedi.inc should undefine HAS_UNIT_PNGIMAGE'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI2006}{$IFDEF HAS_UNIT_PNGIMAGE}{$MESSAGE ERROR 'Jedi.inc should indefine HAS_UNIT_PNGIMAGE'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI2009_UP}{$IFNDEF HAS_UNIT_PNGIMAGE}{$MESSAGE ERROR 'edi.inc should set HAS_UNIT_PNGIMAGE'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI7}{$IFDEF HAS_UNIT_SYSTEM_UITYPES}{$MESSAGE ERROR 'Jedi.inc should undefine HAS_UNIT_SYSTEM_UITYPES'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHI2006}{$IFDEF HAS_UNIT_SYSTEM_UITYPES}{$MESSAGE ERROR 'Jedi.inc should indefine HAS_UNIT_SYSTEM_UITYPES'}{$ENDIF}{$ENDIF}
{$IFDEF DELPHIXE2_UP}{$IFNDEF HAS_UNIT_SYSTEM_UITYPES}{$MESSAGE ERROR 'edi.inc should set HAS_UNIT_SYSTEM_UITYPES'}{$ENDIF}{$ENDIF}
