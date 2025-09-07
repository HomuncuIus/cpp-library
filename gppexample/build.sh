# -------------以cpp形式编译，本质也是把所有文件打包到一起-------------
# g++ <CPP_FILES> -o <OUTPUT_FILE>，一下两种写法不影响编译结果
# g++ main.cpp math/* -o main 
# g++ math/* main.cpp -o main
# rm main

# -------------以静态库形式编译-------------
# 依赖关系 main.cpp -> math.a -> math_info.a
# 1. 打包静态库
mkdir -p lib
cd math
g++ -c math_info.cpp -o math_info.o
ar rcs libstaticmathinfo.a math_info.o
g++ -c math.cpp -o math.o
ar rcs libstaticmath.a math.o 

# 2. 移动静态库到目标路径，并清理当前路径
mv libstaticmathinfo.a libstaticmath.a /mnt/c/Develop/CppLearning/cpp-library/gppexample/lib
rm math_info.o math.o 
cd -

# 3. 编译主文件为可执行文件
g++ -o main main.cpp -Llib -lstaticmath -lstaticmathinfo
./main

# 4. 清理环境
echo "按下任意键清理编译文件..."
read

rm -rf lib
rm main

# # -------------以动态库形式编译-------------
# # 1. 打包动态库
# mkdir -p shared_lib
# cd math
# g++ -c -fPIC math.cpp
# g++ -c -fPIC math_info.cpp
# g++ -shared -o libsharedmath.so math.o
# g++ -shared -o libsharedmathinfo.so math_info.o

# # 2. 移动动态库到目标路径，并清理当前路径
# mv libsharedmath.so libsharedmathinfo.so ../shared_lib/
# rm math_info.o math.o 
# cd -

# # 3. 编译主文件为可执行文件，并且添加动态库地址
# g++ -o main main.cpp -Lshared_lib -lsharedmath -lsharedmathinfo
# export LD_LIBRARY_PATH=/mnt/c/Develop/CppLearning/cpp-library/gppexample/shared_lib:$LD_LIBRARY_PATH
# ./main

# # 4. 清理环境
# echo "按下任意键清理编译文件..."
# read
# export LD_LIBRARY_PATH=${LD_LIBRARY_PATH#/mnt/c/Develop/CppLearning/cpp-library/gppexample/shared_lib:}
# rm -rf shared_lib
# rm main