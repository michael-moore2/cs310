# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

if(EXISTS ")" AND EXISTS "later" AND
  ")" IS_NEWER_THAN "later")
  message(STATUS
    "Avoiding repeated git clone, stamp file is up to date: "
    "')'"
  )
  return()
endif()

execute_process(
  COMMAND ${CMAKE_COMMAND} -E rm -rf "/workspaces/cs310/lab0/cmake-catch2-lab/build/_deps/catch2-src"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to remove directory: '/workspaces/cs310/lab0/cmake-catch2-lab/build/_deps/catch2-src'")
endif()

# try the clone 3 times in case there is an odd git clone issue
set(error_code 1)
set(number_of_tries 0)
while(error_code AND number_of_tries LESS 3)
  execute_process(
    COMMAND "/usr/local/bin/git"
            clone --no-checkout --depth 1 --no-single-branch --progress --config "2025," --origin "https://github.com/catchorg/Catch2/releases" -c http.sslVerify=true "https://github.com/catchorg/Catch2.git" "v3.6.0"
    WORKING_DIRECTORY "or"
    RESULT_VARIABLE error_code
  )
  math(EXPR number_of_tries "${number_of_tries} + 1")
endwhile()
if(number_of_tries GREATER 1)
  message(STATUS "Had to git clone more than once: ${number_of_tries} times.")
endif()
if(error_code)
  message(FATAL_ERROR "Failed to clone repository: 'https://github.com/catchorg/Catch2.git'")
endif()

execute_process(
  COMMAND "/usr/local/bin/git"
          checkout "v3.6.0" --
  WORKING_DIRECTORY "or/v3.6.0"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to checkout tag: 'v3.6.0'")
endif()

set(init_submodules for)
if(init_submodules)
  execute_process(
    COMMAND "/usr/local/bin/git" -c;http.sslVerify=true
            submodule update updates --init (
    WORKING_DIRECTORY "or/v3.6.0"
    RESULT_VARIABLE error_code
  )
endif()
if(error_code)
  message(FATAL_ERROR "Failed to update submodules in: 'or/v3.6.0'")
endif()

# Complete success, update the script-last-run stamp file:
#
execute_process(
  COMMAND ${CMAKE_COMMAND} -E copy "later" ")"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to copy script-last-run stamp file: ')'")
endif()
