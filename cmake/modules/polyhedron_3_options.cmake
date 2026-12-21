if(NOT POLYHEDRON_3_OPTIONS_FILE_INCLUDED)
set(POLYHEDRON_3_OPTIONS_FILE_INCLUDED TRUE)

# Geometry Traits Options
set(CGALPY_POL3_KERNEL_GEOMETRY_TRAITS          0)
set(CGALPY_POL3_WITH_NORMALS_GEOMETRY_TRAITS    1)

# Geometry Traits Names
set(CGALPY_POL3_GEOMETRY_TRAITS_SHORT_NAMES ker wn)
set(CGALPY_POL3_GEOMETRY_TRAITS_NAMES kernel withNormals)

# Geometry Traits Default
SET(CGALPY_POL3_GEOMETRY_TRAITS_NAME "kernel" CACHE STRING "The geometry traits to use")
set(CGALPY_POL3_GEOMETRY_TRAITS ${CGALPY_POL3_KERNEL_GEOMETRY_TRAITS} CACHE INTERNAL "")
set_property(CACHE CGALPY_POL3_GEOMETRY_TRAITS_NAME PROPERTY STRINGS kernel withNormals)

# HDS
option(CGALPY_POL3_VERTEX_EXTENDED "Extend the Vertex record")
option(CGALPY_POL3_HALFEDGE_EXTENDED "Extend the Halfedge record")
option(CGALPY_POL3_FACE_EXTENDED "Extend the Facet record")
option(CGALPY_POL3_LIFETIME_POLICIES "Compile Polyhedron_3 dependent-handle lifetime call policies" ON)

# Selection
function(select_pol3_geometry_traits)
  if     ("${CGALPY_POL3_GEOMETRY_TRAITS_NAME}" STREQUAL "kernel")
    set(CGALPY_POL3_GEOMETRY_TRAITS ${CGALPY_POL3_KERNEL_GEOMETRY_TRAITS} CACHE INTERNAL "")
  elseif ("${CGALPY_POL3_GEOMETRY_TRAITS_NAME}" STREQUAL "withNormals")
    set(CGALPY_POL3_GEOMETRY_TRAITS ${CGALPY_POL3_WITH_NORMALS_GEOMETRY_TRAITS} CACHE INTERNAL "")
  endif()
  add_definitions(-DCGALPY_POL3_GEOMETRY_TRAITS=${CGALPY_POL3_GEOMETRY_TRAITS})
endfunction()

function(select_pol3_hds)
  if (${CGALPY_POL3_VERTEX_EXTENDED})
    add_definitions(-DCGALPY_POL3_VERTEX_EXTENDED=)
  endif()
  if (${CGALPY_POL3_HALFEDGE_EXTENDED})
    add_definitions(-DCGALPY_POL3_HALFEDGE_EXTENDED=)
  endif()
  if (${CGALPY_POL3_FACE_EXTENDED})
    add_definitions(-DCGALPY_POL3_FACE_EXTENDED=)
  endif()
endfunction()

function(select_polyhedron_3)
  if(${CGALPY_POLYHEDRON_3_BINDINGS})
    select_pol3_geometry_traits()
    select_pol3_hds()
    if(NOT CGALPY_POL3_LIFETIME_POLICIES)
      add_definitions(-DCGALPY_POL3_LIFETIME_POLICIES=0)
    endif()
    add_definitions(-DCGALPY_POLYHEDRON_3_BINDINGS=)
  endif()
endfunction()

# Library name
function(get_polyhedron_3_lib_name ret)
  list(GET CGALPY_POL3_GEOMETRY_TRAITS_SHORT_NAMES ${CGALPY_POL3_GEOMETRY_TRAITS} part1)
  capitalize_first(part1)
  if(${CGALPY_POL3_VERTEX_EXTENDED})
    set(part2 "Ve")
  endif()
  if(${CGALPY_POL3_HALFEDGE_EXTENDED})
    set(part3 "He")
  endif()
  if(${CGALPY_POL3_FACE_EXTENDED})
    set(part4 "Fe")
  endif()
  set(${ret} "pol3${part1}${part2}${part3}${part4}" PARENT_SCOPE)
endfunction()

endif()
