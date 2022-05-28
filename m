From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pikepdf: fix build on aarch64-darwin
Date: Sat, 28 May 2022 23:43:54 +0000
Message-ID: <175207.c1140344561@nixpkgs.nixlore.dev>
In-Reply-To: <175207@nixpkgs.nixlore.dev>
References: <175207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175207#issuecomment-1140344561
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 175207` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- paperless-ngx

  2 packages failed to build:

- ocrmypdf (python39Packages.ocrmypdf)
- python310Packages.ocrmypdf

  4 packages built:

- img2pdf (python39Packages.img2pdf)
- python310Packages.img2pdf
- python310Packages.pikepdf
- python39Packages.pikepdf
