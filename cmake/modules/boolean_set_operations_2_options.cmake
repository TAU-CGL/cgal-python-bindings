if(NOT BOOLEAN_SET_OPERATIONS_2_OPTIONS_FILE_INCLUDED)
set(BOOLEAN_SET_OPERATIONS_2_OPTIONS_FILE_INCLUDED TRUE)

function(select_boolean_set_operations_2)
  if(${CGALPY_BOOLEAN_SET_OPERATIONS_2_BINDINGS})
    add_definitions(-DCGALPY_BOOLEAN_SET_OPERATIONS_2_BINDINGS=)
  endif()
endfunction()

function(get_boolean_set_operations_2_lib_name ret)
  set(${ret} "bso2" PARENT_SCOPE)
endfunction()

endif()
