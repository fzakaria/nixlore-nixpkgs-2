From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3: drop libGL on darwin
Date: Thu, 08 Jun 2023 18:38:21 +0000
Message-ID: <236055.c1583150095@nixpkgs.nixlore.dev>
In-Reply-To: <236055@nixpkgs.nixlore.dev>
References: <236055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236055#issuecomment-1583150095
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 236055` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- blender
- blender-hip
- chickenPackages_5.chickenEggs.hypergiant
- esshader
- glfw-wayland
- glslviewer
- librealsense-gui
- librealsense-gui.dev
- snekim
- taisei
- tev

  16 packages built:

- MIDIVisualizer
- chickenPackages_5.chickenEggs.glfw3
- embree
- glfw (glfw3)
- idrisPackages.glfw
- mmlgui
- openmvs
- python310Packages.glfw
- python310Packages.glfw.dist
- python311Packages.glfw
- python311Packages.glfw.dist
- sdrpp
- tracy
- vk-bootstrap
- vk-bootstrap.dev
- vlang
