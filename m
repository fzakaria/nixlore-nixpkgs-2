From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add scipy and pyyaml to FreeCAD, fix vtk8 build on gcc10
Date: Thu, 07 Jan 2021 16:07:53 +0000
Message-ID: <108424.c756211385@nixpkgs.nixlore.dev>
In-Reply-To: <108424@nixpkgs.nixlore.dev>
References: <108424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108424#issuecomment-756211385
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108424` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pcl

  12 packages failed to build:

- appcsxcad
- libsForQt5.qcsxcad (libsForQt515.qcsxcad)
- libsForQt512.qcsxcad
- libsForQt514.qcsxcad
- openems
- python37Packages.python-csxcad
- python37Packages.python-openems
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.python-csxcad
- python39Packages.python-openems
- vtkWithQt5

  20 packages built:

- cq-editor
- csxcad
- freecad
- horizon-eda
- inkcut
- inkscape-extensions.inkcut
- mirtk
- opencascade
- python37Packages.cadquery
- python37Packages.enamlx
- python37Packages.pythonocc-core
- python37Packages.vtk_8
- python38Packages.enamlx
- python38Packages.pythonocc-core
- python38Packages.vtk_8
- python39Packages.enamlx
- python39Packages.pythonocc-core
- python39Packages.vtk_8
- smesh
- vtk (vtk_8)
