From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python3Packages.glueviz: init at 1.14.1
Date: Fri, 10 Nov 2023 23:43:47 +0000
Message-ID: <208665.c1806567492@nixpkgs.nixlore.dev>
In-Reply-To: <208665@nixpkgs.nixlore.dev>
References: <208665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208665#issuecomment-1806567492
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 208665` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python310Packages.echo
- python310Packages.echo.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python311Packages.echo
- python311Packages.echo.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist

  8 packages built:

- python310Packages.fast-histogram
- python310Packages.fast-histogram.dist
- python310Packages.mpl-scatter-density
- python310Packages.mpl-scatter-density.dist
- python311Packages.fast-histogram
- python311Packages.fast-histogram.dist
- python311Packages.mpl-scatter-density
- python311Packages.mpl-scatter-density.dist

[build logs](https://gist.github.com/pbsds/6642c77e54bc49c5d5e6ecd538a2ca14)
