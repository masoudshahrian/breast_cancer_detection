
# Breast Cancer Detection using Grasshopper Optimization Algorithm (GOA) and K-Means Clustering

This project provides a MATLAB implementation for **breast cancer tumor detection** using MRI images. The method combines the **Grasshopper Optimization Algorithm (GOA)** with **K-Means clustering** to segment the input image and identify suspected tumor regions.

The implementation is based on the following research paper:
**Reference:**
[https://ieeexplore.ieee.org/document/9349601](https://ieeexplore.ieee.org/document/9349601)

---

## 📌 Features

* Utilizes the Grasshopper Optimization Algorithm (GOA)
* Integrates GOA with MATLAB’s K-Means clustering for improved segmentation
* Supports changing the input image
* Adjustable number of segments using parameter **k**
* Suitable for MRI-based breast cancer tumor detection

---

## 📁 Project Structure

* `RUN.m`
  Main execution script for running the algorithm and viewing results.

* `ClusteringCost2.m`
  Objective (cost) function used during optimization.

* Other files
  Supporting functions required for the GOA algorithm and clustering process.

---

## ▶️ How to Run

1. Open MATLAB and load the project folder.
2. Make sure all files are located in the same directory.
3. Run the following script:

```matlab
RUN
```

---

## 🖼️ Changing the Input Image

To use a different image:

1. Copy your desired image into the project folder.
2. Update the image name in `RUN.m`:

```matlab
img1 = imread('breast-cancer-mri-general.jpg');
```

Replace the filename with your new image name.

---

## 🔧 Adjustable Parameters

### ● Number of Segments (Clusters)

You can change the number of clusters by modifying **k**:

```matlab
k = 3;  % Example
```

Higher or lower values will affect the segmentation quality.

### ● Objective Function

The cost function for the optimization process is located in:

```
ClusteringCost2.m
```

---

## 📚 Reference

This work is based on the following research paper:
**“An Algorithm for the Recognition of Motion-Blurred QR Codes Based on Generative Adversarial Networks and Attention Mechanisms”**
Available at: [https://ieeexplore.ieee.org/document/9349601](https://ieeexplore.ieee.org/document/9349601)

---

