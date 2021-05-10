From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Mon, 10 May 2021 18:17:10 +0000
Message-ID: <122472.c837084274@nixpkgs.nixlore.dev>
In-Reply-To: <122472@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#issuecomment-837084274
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122472` at 83755d7c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  101 packages marked as broken and skipped:

- OVMF-CSM
- belle-sip
- cassandra_2_1
- cassandra_2_2
- cvc4
- deeptools
- gtmess
- herwig
- impressive
- liblinphone
- ...

  2 packages failed to build:

- helmholtz <https://gist.github.com/0d8a3e17cdc7bc337ff4319c2c4f86bb>
- python38Packages.spyder-kernels_0_5 <https://gist.github.com/bf48afa34ee55cb5c9b62ce8d946fa2b>

  546 packages skipped due to time constraints:

- DisnixWebService
- OVMF
- OVMF-secureBoot
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- ...

  122 packages built successfully:

- anki
- asciidoc-full-with-plugins
- bwidget
- cbrowser
- corrscope
- dejagnu
- dirdiff
- expect
- fop
- graph-cli
- hydrus
- image-analyzer
- incrtcl
- itktcl
- jre8 (jre8_headless)
- mavproxy
- mnemosyne
- mrpeach
- poke
- puredata
- puremapping
- pyspread
- python38Packages.Pmw
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.ase
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.deap
- python38Packages.dufte
- python38Packages.fonttools
- python38Packages.genome-collector
- python38Packages.glymur
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.imagecorruptions
- python38Packages.ipympl
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.matplotlib
- python38Packages.memory_profiler
- python38Packages.monty
- python38Packages.moviepy
- python38Packages.mplfinance
- python38Packages.osmpythontools
- python38Packages.panel
- python38Packages.parfive
- python38Packages.persim
- python38Packages.phik
- python38Packages.pims
- python38Packages.proglog
- python38Packages.pyalgotrade
- python38Packages.pycm
- python38Packages.pycocotools
- python38Packages.pymatgen
- python38Packages.pyregion
- python38Packages.pyspice
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.pytomlpp
- python38Packages.regional
- python38Packages.scapy
- python38Packages.scikitimage
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.tadasets
- python38Packages.tkinter
- python38Packages.tqdm
- python38Packages.twine
- python38Packages.vidstab
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.colorcet
- python39Packages.dufte
- python39Packages.fonttools
- python39Packages.genome-collector
- python39Packages.holoviews
- python39Packages.ipympl
- python39Packages.lightning
- python39Packages.matplotlib
- python39Packages.memory_profiler
- python39Packages.monty
- python39Packages.mplfinance
- python39Packages.osmpythontools
- python39Packages.panel
- python39Packages.parfive
- python39Packages.persim
- python39Packages.proglog
- python39Packages.pyalgotrade
- python39Packages.pycm
- python39Packages.pycocotools
- python39Packages.pyspice
- python39Packages.pytest-mpl
- python39Packages.pytest-regressions
- python39Packages.pytomlpp
- python39Packages.regional
- python39Packages.scapy
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.spyder-kernels_0_5
- python39Packages.tadasets
- python39Packages.tkinter
- python39Packages.tqdm
- python39Packages.vidstab
- remind
- scid
- scid-vs-pc
- tartube
- tcl2048
- tcllib
- tclreadline
- tclx
- tix
- tk (tk-8_6)
- tk-8_5
- tkcvs
- uudeview
- vkeybd
- wordnet

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122472` at 83755d7c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  66 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- gtmess
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- ...

  1 package failed to build:

- python39Packages.spyder-kernels_0_5 <https://gist.github.com/fc9b2490e6a21fbedec6b43213bfe50f>

  651 packages skipped due to time constraints:

- DisnixWebService
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- ...

  132 packages built successfully:

- anki
- asciidoc-full-with-plugins
- bwidget
- cbrowser
- corrscope
- deeptools
- dejagnu
- dirdiff
- expect
- fop
- fossil
- fxlinuxprintutil
- graph-cli
- helmholtz
- hydrus
- image-analyzer
- incrtcl
- itktcl
- jre8
- lc3tools
- liberation_ttf (liberation_ttf_v2)
- mavproxy
- maxlib
- mnemosyne
- mrpeach
- open-watcom-bin
- poke
- puredata
- puremapping
- pyspread
- python38Packages.Pmw
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.ase
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.deap
- python38Packages.dufte
- python38Packages.fonttools
- python38Packages.genome-collector
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.ipympl
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.matplotlib
- python38Packages.memory_profiler
- python38Packages.monty
- python38Packages.moviepy
- python38Packages.mplfinance
- python38Packages.nbval
- python38Packages.osmpythontools
- python38Packages.panel
- python38Packages.parfive
- python38Packages.persim
- python38Packages.phik
- python38Packages.proglog
- python38Packages.pyalgotrade
- python38Packages.pycm
- python38Packages.pycocotools
- python38Packages.pymatgen
- python38Packages.pyspice
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.pytomlpp
- python38Packages.regional
- python38Packages.ripser
- python38Packages.scapy
- python38Packages.scikit-bio
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.spyder-kernels_0_5
- python38Packages.tadasets
- python38Packages.tkinter
- python38Packages.tqdm
- python38Packages.twine
- python38Packages.vidstab
- python38Packages.wordcloud
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.castepxbin
- python39Packages.colorcet
- python39Packages.deap
- python39Packages.dufte
- python39Packages.fonttools
- python39Packages.genome-collector
- python39Packages.holoviews
- python39Packages.ipympl
- python39Packages.lightning
- python39Packages.matplotlib
- python39Packages.memory_profiler
- python39Packages.monty
- python39Packages.mplfinance
- python39Packages.nbval
- python39Packages.osmpythontools
- python39Packages.panel
- python39Packages.parfive
- python39Packages.persim
- python39Packages.proglog
- python39Packages.pyalgotrade
- python39Packages.pycm
- python39Packages.pycocotools
- python39Packages.pymatgen
- python39Packages.pyspice
- python39Packages.pytest-mpl
- python39Packages.pytest-regressions
- python39Packages.pytomlpp
- python39Packages.regional
- python39Packages.scapy
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.tadasets
- python39Packages.tkinter
- python39Packages.tqdm
- python39Packages.vidstab
- remind
- scid
- scid-vs-pc
- tartube
- tcl2048
- tcllib
- tclreadline
- tclx
- tix
- tk (tk-8_6)
- tk-8_5
- tkcvs
- uudeview
- vkeybd
- wordnet
- wyrd

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
