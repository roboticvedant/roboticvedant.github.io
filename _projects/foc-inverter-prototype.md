---
layout: page
title: FOC Inverter Prototype
description: A bench prototype for the MSU Solar Racing Team’s motor controller, using an STM32 microcontroller and an FNA25060 power module.
img: assets/img/foc_motorC_prototype.png
importance: 2
category: Solar Car
giscus_comments: true
---

Dashiel Matlock and I worked on the first motor controller prototype for the [MSU Solar Racing Team](https://msusolar.com/). I developed and tested control firmware for a three-phase inverter. Our first question was whether we could run a motor on the bench using field-oriented control (FOC) before designing a power stage for the car.

{% include figure.liquid loading="eager" path=page.img alt="Prototype inverter board connected to a bench power supply and a spinning motor" class="img-fluid rounded z-depth-1" %}

## The bench setup

We used an **FNA25060 intelligent power module** for the inverter and an **STM32** development platform for the controller. The module handles the power switching. The microcontroller decides how to switch each phase to get the motor currents we want.

Using an integrated module and bench supplies let us test the control concept separately from the design of a custom inverter board. The team's [STM32F302R8 firmware repository](https://github.com/MSU-Solar/motor_controller_schip) includes the development setup and build instructions.

## How the current loop works

The three phase currents change continuously as the motor spins. FOC makes them easier to regulate by expressing them in a coordinate system that turns with the rotor.

1. The **Clarke transform** describes the three phase currents along two stationary axes.
2. The **Park transform** uses the rotor angle to rotate those axes. One component aligns with the rotor's magnetic field and the other acts perpendicular to it.
3. **Proportional-integral controllers** compare those two currents with their targets and calculate the voltage commands. The inverter then applies those commands through pulse-width modulation.

I cover the equations and switching strategy in my [modulation and field-oriented control notes (PDF)](/assets/pdf/modulation_foc.pdf).

## What changed for the solar car

The prototype demonstrated basic motor control on the bench. The car also needed its own low-voltage supplies, a way to remove heat and predictable responses to faults. For the [second-generation traction inverter](/projects/traction-inverter-foc-v2/), we replaced the integrated module with discrete silicon carbide MOSFETs. I led the motor modeling, controls and firmware work for that design.
