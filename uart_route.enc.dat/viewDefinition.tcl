if {![namespace exists ::IMEX]} { namespace eval ::IMEX {} }
set ::IMEX::dataVar [file dirname [file normalize [info script]]]
set ::IMEX::libVar ${::IMEX::dataVar}/libs

create_library_set -name SLOW\
   -timing\
    [list ${::IMEX::libVar}/mmmc/slow.lib]
create_library_set -name FAST\
   -timing\
    [list ${::IMEX::libVar}/mmmc/fast.lib]
create_rc_corner -name MIN\
   -preRoute_res 1\
   -postRoute_res 1\
   -preRoute_cap 1\
   -postRoute_cap 1\
   -postRoute_xcap 1\
   -preRoute_clkres 0\
   -preRoute_clkcap 0\
   -T 0
create_rc_corner -name MAX\
   -preRoute_res 1\
   -postRoute_res 1\
   -preRoute_cap 1\
   -postRoute_cap 1\
   -postRoute_xcap 1\
   -preRoute_clkres 0\
   -preRoute_clkcap 0\
   -T 125
create_delay_corner -name MINIMUM\
   -library_set FAST\
   -rc_corner MIN
create_delay_corner -name MAXIMUM\
   -library_set SLOW\
   -rc_corner MAX
create_constraint_mode -name SDC\
   -sdc_files\
    [list /dev/null]
create_analysis_view -name BEST -constraint_mode SDC -delay_corner MINIMUM
create_analysis_view -name WORST -constraint_mode SDC -delay_corner MAXIMUM
set_analysis_view -setup [list WORST] -hold [list BEST]
