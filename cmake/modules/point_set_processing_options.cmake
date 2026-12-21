# Author(s): Utkarsh Khajuria <utkarshkhajuria55@gmail.com>

if (NOT POINT_SET_PROCESSING_OPTIONS_FILE_INCLUDED)
set(POINT_SET_PROCESSING_OPTIONS_FILE_INCLUDED TRUE)

function(select_point_set_processing)
  if (CGALPY_POINT_SET_PROCESSING_BINDINGS)
    add_definitions(-DCGALPY_POINT_SET_PROCESSING_BINDINGS=)
  endif()
endfunction()

# library name
function(get_point_set_processing_lib_name ret)
  set(${ret} "psp" PARENT_SCOPE)
endfunction()

endif()
