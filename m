From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix SUNDIALS for macOS M1
Date: Mon, 04 Apr 2022 22:18:14 +0000
Message-ID: <166093.c1088067694@nixpkgs.nixlore.dev>
In-Reply-To: <166093@nixpkgs.nixlore.dev>
References: <166093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166093#issuecomment-1088067694
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 166093` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- librsb
- octave-jit
- octavePackages.dicom
- octavePackages.fem-fenics
- octavePackages.gsl
- octavePackages.level-set
- octavePackages.ocl
- octavePackages.sparsersb
- octavePackages.strings
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.video
- octavePackages.vrml

  56 packages failed to build:

- gama
- minc_widgets
- octave
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.data-smoothing
- octavePackages.database
- octavePackages.dataframe
- octavePackages.divand
- octavePackages.doctest
- octavePackages.econometrics
- octavePackages.financial
- octavePackages.fits
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.parallel
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.windows
- octavePackages.zeromq

  1 package built:

- sundials
