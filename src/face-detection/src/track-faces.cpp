#include <iostream>
#include <string>
#include <opencv2/opencv.hpp>
#include <opencv2/objdetect.hpp>


std::string get_img_path(std::string img_name)
{
    return std::string(RESOURCE_DIR) + "/imgs/" + img_name;
}

std::string get_model_path(std::string model_name)
{
    return std::string(RESOURCE_DIR) + "/models/" + model_name;
}


int main(int argc, char* argv[])
{
    // Upload the image
    cv::Mat img = cv::imread(get_img_path("person_1.jpg"));
    if(img.empty())
    {
        std::cerr << "Erro ao carregar a imagem!" << std::endl;
        return -1;
    }

    // Upload pre-trainned face classifier
    cv::CascadeClassifier face_cascade;
    if (!face_cascade.load(get_model_path("haarcascade_frontalface_default.xml"))) 
    {
        std::cerr << "Erro ao carregar o classificador Haar!" << std::endl;
        return -1;
    }

    // Convert image to grayscale
    cv::cvtColor(img, img, cv::COLOR_BGR2GRAY);

    // Detect faces
    std::vector<cv::Rect> faces;
    face_cascade.detectMultiScale(img, faces, 1.1, 3, 0, cv::Size(30, 30));

    // Draw bounding boxes
    for (const auto &face : faces)
    {
        cv::rectangle(img, face, cv::Scalar(0, 255, 0), 2);
    }

    // Create a visualization window
    cv::namedWindow("Imagem carregada", cv::WINDOW_NORMAL);
    cv::resizeWindow("Imagem carregada", 500, 500);

    // Show the image
    cv::imshow("Imagem carregada", img);
    cv::waitKey(0);

    return 0;
}