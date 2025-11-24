# 🪙 Coin Detection & Classification (MATLAB – Image Processing)

This project detects and classifies coins in the image **coins.png** using classical image processing techniques in MATLAB.  
The system performs two core tasks:

## Project Objectives
- **Count** the total number of coins in the image  
- **Classify** coins into **small** and **large** based on their size (equivalent diameter)

---

## Overview

The project uses several key image processing steps:

- Convert the image to **grayscale**
- Apply **Otsu thresholding** to segment coins from the background
- Clean the binary mask through morphological operations
- Detect individual coins using **connected component analysis**
- Extract geometric features using `regionprops`
- Perform **k-means clustering** on the equivalent diameters
- Visualize results using labeled images and histograms

 **Final Result:**  
The system detects **10 coins** and classifies them into:  
- **4 Small coins**  
- **6 Large coins**
  
  
<img width="167" height="141" alt="image" src="https://github.com/user-attachments/assets/2a565463-dc59-495d-8e05-8cc491f7e553" />


![image](https://github.com/user-attachments/assets/dba039b3-9b2e-497a-9280-0ae69f3a3c0e)

---

##  Technologies & Methods
- MATLAB  
- Image Processing Toolbox  
- Otsu Thresholding  
- Morphological operations  
- Region-based feature extraction  
- K-means clustering  
- Visualization with histograms and pseudo-color mapping  

---

##  Visual Outputs
The program generates the following figures:

- Histogram of the grayscale image with Otsu threshold  
- Binary mask after preprocessing  
- Original image with labeled coins (**S** for small, **L** for large)  
- Pseudo-colored labeled coins (each coin in a different color)  
- Histogram of coin diameters  
- Bar chart showing count of small vs. large coins  

<img width="165" height="142" alt="image" src="https://github.com/user-attachments/assets/b8750139-eede-4427-b62a-edfc78fff0db" />
<img width="170" height="141" alt="image" src="https://github.com/user-attachments/assets/f62e2dde-1912-4a08-bed1-48069c5747ae" />
<img width="171" height="143" alt="image" src="https://github.com/user-attachments/assets/ef9469a5-970e-4d98-902f-09851ba45a40" />
<img width="216" height="177" alt="image" src="https://github.com/user-attachments/assets/34d82b9a-2cfb-47fd-8dd2-a22cf85e98df" />
<img width="198" height="175" alt="image" src="https://github.com/user-attachments/assets/d8ea967f-e21e-405f-90c6-c94125516c20" />















