From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gcc: 11.2.0 -> 11.3.0" for aarch64-darwin
Date: Fri, 06 May 2022 07:08:38 +0000
Message-ID: <171611.c1119321706@nixpkgs.nixlore.dev>
In-Reply-To: <171611@nixpkgs.nixlore.dev>
References: <171611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171611#issuecomment-1119321706
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can go to 22.05 but not as default.  There will surely be many packages to fix, at least with missing #includes.
