#include <iostream>
#include <string>
#include <opencv2/opencv.hpp>


std::string get_img_path(std::string img_name)
{
    return std::string(RESOURCE_DIR) + "/img/" + img_name;
}


int main(int argc, char* argv[])
{
    // Upload the image
    cv::Mat img = cv::imread(get_img_path("beyonce_face.jpg"));

    if(img.empty())
        return -1;

    // Create a visualization window
    cv::namedWindow("Imagem carregada", cv::WINDOW_NORMAL);
    cv::resizeWindow("Imagem carregada", 500, 500);

    // Show the image
    cv::imshow("Imagem carregada", img);
    cv::waitKey(0);

    return 0;
}