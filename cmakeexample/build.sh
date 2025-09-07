
mkdir -p build
cmake -B build
cmake --build build

/mnt/c/Develop/CppLearning/cpp-library/cmakeexample/build/main
# 仅在编译动态库时打开此内容,用来观察动态库文件和可执行文件的依赖关系
echo "ldd /mnt/c/Develop/CppLearning/cpp-library/cmakeexample/build/main"
ldd /mnt/c/Develop/CppLearning/cpp-library/cmakeexample/build/main
echo "ldd /mnt/c/Develop/CppLearning/cpp-library/cmakeexample/build/math/libmathsharedlib.so"
ldd /mnt/c/Develop/CppLearning/cpp-library/cmakeexample/build/math/libmathsharedlib.so
echo "ldd /mnt/c/Develop/CppLearning/cpp-library/cmakeexample/build/math/libmathinfosharedlib.so"
ldd /mnt/c/Develop/CppLearning/cpp-library/cmakeexample/build/math/libmathinfosharedlib.so


echo "按下任意键清理编译文件..."
read
rm -rf build
