From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: Add Darwin application
Date: Tue, 22 Mar 2022 05:42:07 +0000
Message-ID: <165118.c1074748185@nixpkgs.nixlore.dev>
In-Reply-To: <165118@nixpkgs.nixlore.dev>
References: <165118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165118#issuecomment-1074748185
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 165118` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- beamerpresenter

  3 packages failed to build:

- ocrmypdf (python39Packages.ocrmypdf)
- paperless-ng
- python310Packages.ocrmypdf

  6 packages built:

- img2pdf (python39Packages.img2pdf)
- mcomix3
- mupdf
- python310Packages.img2pdf
- python310Packages.pikepdf
- python39Packages.pikepdf
