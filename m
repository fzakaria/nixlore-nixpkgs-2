From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exempi: 2.6.2 -> 2.6.3
Date: Sat, 04 Feb 2023 18:36:19 +0000
Message-ID: <205761.c1416821358@nixpkgs.nixlore.dev>
In-Reply-To: <205761@nixpkgs.nixlore.dev>
References: <205761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205761#issuecomment-1416821358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 205761` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- datalad
- gnome.eog
- gnome.nautilus-python
- mate.atril
- mate.caja
- mate.caja-extensions
- mate.engrampa
- mate.eom
- mate.mate-control-center
- mate.mate-settings-daemon-wrapped
- mate.mate-user-share
- mate.python-caja
- mirage-im
- paperless-ngx
- python310Packages.Nikola
- python39Packages.Nikola
- skytemple
- streamdeck-ui

  11 packages failed to build:

- python310Packages.cairocffi
- python310Packages.cairosvg
- python310Packages.graphite-web
- python310Packages.pygal
- python310Packages.wavedrom
- python39Packages.cairocffi
- python39Packages.cairosvg
- python39Packages.graphite-web
- python39Packages.pygal
- python39Packages.wavedrom
- xsser

  10 packages built:

- exempi
- img2pdf (python310Packages.img2pdf)
- ocrmypdf (python310Packages.ocrmypdf)
- python310Packages.pikepdf
- python310Packages.python-xmp-toolkit
- python39Packages.img2pdf
- python39Packages.ocrmypdf
- python39Packages.pikepdf
- python39Packages.python-xmp-toolkit
- tracker-miners
