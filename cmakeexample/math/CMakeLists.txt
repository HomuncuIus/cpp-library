# # ------------静态库编译------------
# add_library(mathinfostaticlib STATIC math_info.cpp)
# add_library(mathstaticlib STATIC math.cpp)

# ------------动态库编译------------
add_library(mathinfosharedlib SHARED math_info.cpp)
add_library(mathsharedlib SHARED math.cpp)
target_link_libraries(mathsharedlib mathinfosharedlib)
