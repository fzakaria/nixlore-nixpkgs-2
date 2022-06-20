From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: unbreak on darwin using VTK_VERSIONED_INSTALL
Date: Mon, 20 Jun 2022 12:57:49 +0000
Message-ID: <178291.c1160416470@nixpkgs.nixlore.dev>
In-Reply-To: <178291@nixpkgs.nixlore.dev>
References: <178291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178291#issuecomment-1160416470
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 178291` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- ants
- c3d
- elastix
- elmerfem
- ezminc
- inkcut
- itk4
- opencascade
- pcl
- python310Packages.dicom2nifti
- python310Packages.enamlx
- python310Packages.mayavi
- python310Packages.pythonocc-core
- python310Packages.vtk
- python39Packages.dicom2nifti
- python39Packages.enamlx
- python39Packages.mayavi
- python39Packages.pythonocc-core
- python39Packages.vtk
- smesh
- vtk
- vtkWithQt5
- vtk_7
- vtk_8
- vtk_8_withQt5

  3 packages built:

- f3d
- vtk_9
- vtk_9_withQt5
