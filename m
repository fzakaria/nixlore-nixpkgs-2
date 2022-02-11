From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtabmap: init at unstable-2022-02-07
Date: Fri, 11 Feb 2022 06:43:29 +0000
Message-ID: <158778.c1035922407@nixpkgs.nixlore.dev>
In-Reply-To: <158778@nixpkgs.nixlore.dev>
References: <158778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158778#issuecomment-1035922407
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158778` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- cq-editor

  1 package failed to build:

- freecad

  47 packages built:

- ants
- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- ezminc
- f3d
- gdcm
- horizon-eda
- inkcut
- inkscape-extensions.inkcut
- itk
- itk4
- libsForQt5.qcsxcad (libsForQt515.qcsxcad ,plasma5Packages.qcsxcad)
- libsForQt512.qcsxcad
- libsForQt514.qcsxcad
- mirtk
- mrtrix
- octavePackages.dicom
- opencascade
- openems
- pcl
- python310Packages.dicom2nifti
- python310Packages.enamlx
- python310Packages.gdcm
- python310Packages.mayavi
- python310Packages.python-csxcad
- python310Packages.python-openems
- python310Packages.pythonocc-core
- python310Packages.vtk
- python39Packages.dicom2nifti
- python39Packages.enamlx
- python39Packages.gdcm
- python39Packages.mayavi
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.pythonocc-core
- python39Packages.vtk
- rtabmap
- simpleitk
- smesh
- vtk (vtk_8)
- vtkWithQt5 (vtk_8_withQt5)
- vtk_7
- vtk_9
- vtk_9_withQt5

<hr>

`freecad` failure also [exists on hydra trunk](https://hydra.nixos.org/build/167036580)
