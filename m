From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.atomicwrites: 1.4.0 -> 1.4.1
Date: Sun, 10 Jul 2022 12:27:27 +0000
Message-ID: <180975.c1179719309@nixpkgs.nixlore.dev>
In-Reply-To: <180975@nixpkgs.nixlore.dev>
References: <180975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180975#issuecomment-1179719309
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 180975` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- glimpsePlugins.exposureBlend
- scribus_1_4

  15 packages failed to build:

- glimpse (glimpsePlugins.gimp)
- glimpse-with-plugins
- glimpsePlugins.bimp
- glimpsePlugins.farbfeld
- glimpsePlugins.fourier
- glimpsePlugins.gap
- glimpsePlugins.gimplensfun
- glimpsePlugins.lightning
- glimpsePlugins.lqrPlugin
- glimpsePlugins.resynthesizer
- glimpsePlugins.texturize
- glimpsePlugins.waveletSharpen
- neard
- todoman
- toppler

  60 packages built:

- arch-install-scripts
- asn2quickder
- bash-preexec
- bashup-events32
- bashup-events44
- bats
- chirp
- corrscope
- dgoss
- fahcontrol
- fehlstart
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gap
- gimpPlugins.gimplensfun
- gimpPlugins.gmic (glimpsePlugins.gmic)
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gnome2.gnome_python
- gnome2.python_rsvg (gnome2.gnome_python_desktop)
- keybinder
- khal
- khard
- lbdb
- lxpanel (lxde.lxpanel)
- mathlibtools (python310Packages.mathlibtools)
- matrix-commander
- mirage-im
- mons
- opsdroid
- pantalaimon
- pantalaimon-headless
- pdf2odt
- pyditz
- python310Packages.atomicwrites
- python310Packages.fpyutils
- python310Packages.matrix-nio
- python310Packages.md-toc
- python310Packages.mypy-boto3-builder
- spyder (python310Packages.spyder)
- vdirsyncer (python310Packages.vdirsyncer)
- python39Packages.atomicwrites
- python39Packages.fpyutils
- python39Packages.mathlibtools
- python39Packages.matrix-nio
- python39Packages.md-toc
- python39Packages.spyder
- python39Packages.vdirsyncer
- quickder
- resholve
- shunit2
- sx
- weechatScripts.weechat-matrix
- yadm
