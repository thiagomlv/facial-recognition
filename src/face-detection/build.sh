# Install dlib

ROOT_DIR=$(pwd)

mkdir -p build bin external resources/models

DEPS=(
    build-essential
    git
    wget
    cmake 
    bzip2
    g++
    pkg-config 
    ninja-build
    libbrotli-dev
    libx11-dev 
    libatlas-base-dev 
    libopencv-dev
    libboost-all-dev
    libjxl-dev
    libavdevice-dev 
    libavfilter-dev 
    libavformat-dev 
    libavcodec-dev 
    libswresample-dev 
    libswscale-dev
    libavutil-dev  
    libopenblas-dev 
    liblapack-dev 
    libx11-dev 
    libpng-dev 
    libjpeg-dev 
    libgif-dev 
    libwebp-dev
    libopencv-dev
)

sudo apt update
sudo apt install -y "${DEPS[@]}"

# Download and install libjxl
cd "$ROOT_DIR/external" 
git clone https://github.com/libjxl/libjxl.git
cd libjxl
git submodule update --init --recursive
cmake -B build -G Ninja -DJPEGXL_ENABLE_SKCMS=ON -DJPEGXL_FORCE_SYSTEM_BROTLI=ON
cmake --build build
sudo cmake --install build

# Download and install dlib
cd "$ROOT_DIR/external" 
git clone https://github.com/davisking/dlib.git 
cd dlib 
mkdir -p build && cd build 
cmake .. -DDLIB_USE_CUDA=OFF -DUSE_AVX_INSTRUCTIONS=ON 
cmake --build . --config Release 
sudo make install 

# Download models
cd "$ROOT_DIR/models"

wget http://dlib.net/files/dlib_face_recognition_resnet_model_v1.dat.bz2
bzip2 -d dlib_face_recognition_resnet_model_v1.dat.bz2
rm -rf dlib_face_recognition_resnet_model_v1.dat.bz

wget http://dlib.net/files/shape_predictor_5_face_landmarks.dat.bz2
bzip2 -d shape_predictor_5_face_landmarks.dat.bz2
rm -rf shape_predictor_5_face_landmarks.dat.bz2
