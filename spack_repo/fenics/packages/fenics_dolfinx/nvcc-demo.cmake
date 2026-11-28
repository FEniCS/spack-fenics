# Injected into an upstream DOLFINx demo with CMAKE_PROJECT_INCLUDE by the
# recipe's test_demo_nvcc. It builds the demo's C++ sources as CUDA, so nvcc
# parses the installed DOLFINx and Basix headers in both its host and device
# passes, as a CUDA application including them would.
#
# The demo's CMakeLists.txt is used unchanged. This file only:
# - enables CUDA at C++20, matching the C++ standard DOLFINx requires;
# - at the end of the demo's directory, marks its .cpp sources as CUDA and
#   drops the compile flags the demo sets itself. Those are warning flags
#   for a GCC or Clang command line (-Wall, -Werror, -Wno-comment, ...),
#   which nvcc rejects. Flags exported by the dolfinx target still apply:
#   they are what a CUDA consumer gets, and are part of what is tested.

enable_language(CUDA)
set(CMAKE_CUDA_STANDARD 20)
set(CMAKE_CUDA_STANDARD_REQUIRED ON)
set(CMAKE_CUDA_EXTENSIONS OFF)

function(_dolfinx_nvcc_test_retarget)
  get_property(_targets DIRECTORY PROPERTY BUILDSYSTEM_TARGETS)
  foreach(_target IN LISTS _targets)
    get_target_property(_type ${_target} TYPE)
    if(NOT _type STREQUAL "EXECUTABLE")
      continue()
    endif()
    get_target_property(_sources ${_target} SOURCES)
    foreach(_source IN LISTS _sources)
      if(_source MATCHES "\\.cpp$")
        set_source_files_properties(
          ${_source}
          PROPERTIES LANGUAGE CUDA COMPILE_FLAGS "" COMPILE_OPTIONS ""
        )
      endif()
    endforeach()
    set_target_properties(${_target} PROPERTIES COMPILE_OPTIONS "")
  endforeach()
endfunction()

# Deferred: the demo adds its target and flags after project() returns.
cmake_language(DEFER CALL _dolfinx_nvcc_test_retarget)
