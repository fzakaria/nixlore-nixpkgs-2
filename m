From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: 9.2.2 -> 9.2.5
Date: Sun, 29 Jan 2023 14:17:14 +0000
Message-ID: <212488.c1407676047@nixpkgs.nixlore.dev>
In-Reply-To: <212488@nixpkgs.nixlore.dev>
References: <212488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212488#issuecomment-1407676047
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 212488` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python310Packages.pyvista
- python310Packages.sfepy
- python311Packages.mayavi

  6 packages built:

- f3d
- python310Packages.mayavi
- python310Packages.vtk
- python311Packages.vtk
- vtk_9
- vtk_9_withQt5
