project(Library)

add_subdirectory(math)

add_executable(main main.cpp)

set(LIBRARY_OUTPUT_DIRECTORY /mnt/c/Develop/CppLearning/cpp-library/cmakeexample/math)
# # ------------静态库编译------------
# # 显式链接子目录下的静态库
# target_link_libraries(main mathstaticlib mathinfostaticlib)



# ------------动态库编译------------
# 显式链接子目录下的静态库
target_link_libraries(main mathsharedlib)



