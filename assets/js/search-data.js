// get the ninja-keys element
const ninja = document.querySelector('ninja-keys');

// add the home and posts menu items
ninja.data = [{
    id: "nav-about",
    title: "about",
    section: "Navigation",
    handler: () => {
      window.location.href = "/~naikveda/";
    },
  },{id: "nav-publications",
          title: "publications",
          description: "Research papers by Vedant Naik and collaborators at Michigan State University on stretchable strain sensors and pneumatic control for soft robots.",
          section: "Navigation",
          handler: () => {
            window.location.href = "/~naikveda/publications/";
          },
        },{id: "nav-projects",
          title: "projects",
          description: "Vedant Naik’s engineering projects include a solar car traction inverter, an autonomous blimp, soft robot sensors and LiDAR for autonomous racing.",
          section: "Navigation",
          handler: () => {
            window.location.href = "/~naikveda/projects/";
          },
        },{id: "nav-cv",
          title: "cv",
          description: "Vedant Naik’s experience in drive inverter firmware at Tesla, automotive sensors at Lucid Motors and robotics research at Michigan State University.",
          section: "Navigation",
          handler: () => {
            window.location.href = "/~naikveda/cv/";
          },
        },{id: "projects-autonomous-blimp-robot",
          title: 'Autonomous Blimp Robot',
          description: "I built a four-thruster blimp and simulated how a disturbance observer keeps it on a circular flight path when a steady force pushes it off course.",
          section: "Projects",handler: () => {
              window.location.href = "/~naikveda/projects/autonomous-blimp-robot/";
            },},{id: "projects-foc-inverter-prototype",
          title: 'FOC Inverter Prototype',
          description: "A bench prototype for the MSU Solar Racing Team’s motor controller, using an STM32 microcontroller and an FNA25060 power module.",
          section: "Projects",handler: () => {
              window.location.href = "/~naikveda/projects/foc-inverter-prototype/";
            },},{id: "projects-lidar-point-visualizer-amp-processor",
          title: 'LiDAR Point Visualizer &amp;amp; Processor',
          description: "We used LiDAR to correct race car positions in the RACECAR dataset, increasing usable training frames from about 14% to 95% in Scene 6.",
          section: "Projects",handler: () => {
              window.location.href = "/~naikveda/projects/lidar-point-visualizer/";
            },},{id: "projects-proprioceptive-soft-robot-sensor-modelling",
          title: 'Proprioceptive Soft Robot Sensor Modelling',
          description: "How three stretchable strain sensors and a time-delay neural network estimate the shape and tip position of a soft robotic arm.",
          section: "Projects",handler: () => {
              window.location.href = "/~naikveda/projects/soft-robot-sensor-modelling/";
            },},{id: "projects-traction-inverter-foc-v2",
          title: 'Traction Inverter (FOC v2)',
          description: "How we modeled the MSU solar car’s motor, built a silicon carbide inverter and demonstrated the first motor spin with six-step commutation.",
          section: "Projects",handler: () => {
              window.location.href = "/~naikveda/projects/traction-inverter-foc-v2/";
            },},{
        id: 'social-email',
        title: 'email',
        section: 'Socials',
        handler: () => {
          window.open("mailto:%76%65%64%61%6E%74@%72%6F%62%6F%74%69%63%76%65%64%61%6E%74.%63%6F%6D", "_blank");
        },
      },{
        id: 'social-github',
        title: 'GitHub',
        section: 'Socials',
        handler: () => {
          window.open("https://github.com/roboticvedant", "_blank");
        },
      },{
        id: 'social-linkedin',
        title: 'LinkedIn',
        section: 'Socials',
        handler: () => {
          window.open("https://www.linkedin.com/in/vedantknaik", "_blank");
        },
      },{
        id: 'social-orcid',
        title: 'ORCID',
        section: 'Socials',
        handler: () => {
          window.open("https://orcid.org/0009-0002-1231-8932", "_blank");
        },
      },{
        id: 'social-scholar',
        title: 'Google Scholar',
        section: 'Socials',
        handler: () => {
          window.open("https://scholar.google.com/citations?user=87iPAZ0AAAAJ", "_blank");
        },
      },{
      id: 'light-theme',
      title: 'Change theme to light',
      description: 'Change the theme of the site to Light',
      section: 'Theme',
      handler: () => {
        setThemeSetting("light");
      },
    },
    {
      id: 'dark-theme',
      title: 'Change theme to dark',
      description: 'Change the theme of the site to Dark',
      section: 'Theme',
      handler: () => {
        setThemeSetting("dark");
      },
    },
    {
      id: 'system-theme',
      title: 'Use system default theme',
      description: 'Change the theme of the site to System Default',
      section: 'Theme',
      handler: () => {
        setThemeSetting("system");
      },
    },];
