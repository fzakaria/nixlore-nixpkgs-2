From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qpdf: 10.4.0 -> 10.6.2
Date: Sat, 19 Feb 2022 05:21:09 +0000
Message-ID: <158961.c1045796177@nixpkgs.nixlore.dev>
In-Reply-To: <158961@nixpkgs.nixlore.dev>
References: <158961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158961#issuecomment-1045796177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158961` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- ocrmypdf (python39Packages.ocrmypdf)
- paperless-ng
- python310Packages.ocrmypdf

  11 packages built:

- cups-filters
- img2pdf (python39Packages.img2pdf)
- pdfarranger
- pdfmixtool
- pdfslicer
- python310Packages.img2pdf
- python310Packages.pikepdf
- python39Packages.pikepdf
- qpdf
- splix
- system-config-printer
