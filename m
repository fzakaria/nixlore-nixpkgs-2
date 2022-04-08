From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poppler: 22.03.0 -> 22.04.0
Date: Fri, 08 Apr 2022 23:34:12 +0000
Message-ID: <167372.c1093478705@nixpkgs.nixlore.dev>
In-Reply-To: <167372@nixpkgs.nixlore.dev>
References: <167372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167372#issuecomment-1093478705
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `libreoffice-fresh` and no patch available [upstream](https://github.com/LibreOffice/core/blob/master/sdext/source/pdfimport/xpdfwrapper/pdfioutdev_gpl.cxx) or in [Arch](https://github.com/archlinux/svntogit-packages/tree/packages/libreoffice-fresh/trunk) yet.
