From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Tue, 05 Apr 2022 07:15:24 +0000
Message-ID: <166451.c1088347263@nixpkgs.nixlore.dev>
In-Reply-To: <166451@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#issuecomment-1088347263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `qt5.qtbase` can no longer find zlib on x86_64-darwin.  Example 21.11 log: https://hydra.nixos.org/build/171602278

EDIT: split to https://github.com/NixOS/nixpkgs/issues/167708
