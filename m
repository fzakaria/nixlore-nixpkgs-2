From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librealsense: Fix bad include directory in cmake
Date: Mon, 19 Jun 2023 20:38:29 +0000
Message-ID: <238621.c1597732824@nixpkgs.nixlore.dev>
In-Reply-To: <238621@nixpkgs.nixlore.dev>
References: <238621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238621#issuecomment-1597732824
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238621` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- librealsense (librealsenseWithoutCuda)
- librealsense-gui
- librealsense-gui.dev
- librealsense.dev (librealsenseWithoutCuda.dev)
- librealsenseWithCuda
- librealsenseWithCuda.dev
- python310Packages.pyrealsense2 (python310Packages.pyrealsense2WithoutCuda)
- python310Packages.pyrealsense2.dev (python310Packages.pyrealsense2WithoutCuda.dev)
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python311Packages.pyrealsense2 (python311Packages.pyrealsense2WithoutCuda)
- python311Packages.pyrealsense2.dev (python311Packages.pyrealsense2WithoutCuda.dev)
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev

LGTM, good work!
