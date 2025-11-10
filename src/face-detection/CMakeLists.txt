cmake_minimum_required(VERSION 3.20)
project(face-detection LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED True)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/bin)

find_package(OpenCV 4.2 REQUIRED)
find_package(dlib REQUIRED)

# ================================= 
#     EXECUTABLES
# =================================

# track-faces
add_executable(track-faces
    src/track-faces.cpp
)

target_link_libraries(track-faces PRIVATE
    ${OpenCV_LIBS}
)

target_compile_definitions(track-faces PRIVATE
    RESOURCE_DIR="${CMAKE_CURRENT_SOURCE_DIR}/resources"
)

# show-img
add_executable(show-img
    src/show-img.cpp
)

target_link_libraries(show-img PRIVATE
    ${OpenCV_LIBS}
)

target_compile_definitions(show-img PRIVATE
    RESOURCE_DIR="${CMAKE_CURRENT_SOURCE_DIR}/resources"
)

# get-embedding
add_executable(get-embedding
    src/get-embedding.cpp
)

target_link_libraries(get-embedding PRIVATE
    ${OpenCV_LIBS}
    dlib::dlib
)

target_compile_definitions(get-embedding PRIVATE
    RESOURCE_DIR="${CMAKE_CURRENT_SOURCE_DIR}/resources"
)