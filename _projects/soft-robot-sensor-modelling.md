---
layout: page
title: Proprioceptive Soft Robot Sensor Modelling
description: How three stretchable strain sensors and a time-delay neural network estimate the shape and tip position of a soft robotic arm.
img: /assets/img/soft_robot.png
additional_images:
  - assets/img/publication_preview/tip-position-soft-robot.gif
importance: 3
category: Smart Microsystems Lab
giscus_comments: true
---

At Michigan State University's [Smart Microsystems Lab](https://smlab.msu.edu/), I worked with Preston Fairchild and our advisor, Dr. Xiaobo Tan, on a question that matters for controlling a soft robot: how can the arm tell where its tip is as it bends?

## Why a single resistance reading is ambiguous

We embedded three conductive rubber strain sensors in a soft arm. Each sensor stretches as the arm bends, changing its electrical resistance. The challenge is that rubber has a memory. At the same stretch, the resistance can differ depending on whether the sensor is stretching or relaxing. It also takes time for the reading to catch up with the motion.

A calibration curve that maps each resistance value to one strain value loses that history. A controller using that curve could infer two different positions for the same bend.

## Estimating the arm's shape

I modeled the sensor dynamics with a **time-delay neural network (TDNN)**. The network takes a short history of measurements, so it can distinguish a rising signal from a falling one even when their latest values match. We used the compensated sensor readings to estimate the shape of the arm and the position of its tip.

We evaluated the sensor model and the complete arm separately. The model achieved **R² above 0.98** and ran at more than **2,000 predictions per second**. In the arm experiments, the average distance between the predicted and measured tip positions was **less than 4% of the arm's total length**.

---

## Publication

📄 _Naik, V.K., Fairchild, P.R. and Tan, X., 2025._  
**"Nonlinear compensation of stretchable strain sensors with application to proprioceptive sensing of soft robotic arm."**  
_Smart Materials and Structures, IOP Publishing._  
[Read the paper on stretchable strain sensors](https://doi.org/10.1088/1361-665X/adb2c7)

---

<div class="row justify-content-sm-center">
  <div class="col-sm-6 mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/soft_robot.png" title="Soft Robotic Manipulator with Integrated Sensor" class="img-fluid rounded z-depth-1" %}
  </div>
  <div class="col-sm-6 mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/publication_preview/tip-position-soft-robot.gif" title="Predicted vs Ground Truth Sensor Output Using TDNN" class="img-fluid rounded z-depth-1" %}
  </div>
</div>

<div class="caption">
  The soft arm prototype and a comparison of the predicted and measured tip positions.
</div>
