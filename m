From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package CachyOS kernels
Date: Tue, 30 Jul 2024 06:45:07 +0000
Message-ID: <214819.c2257589437@nixpkgs.nixlore.dev>
In-Reply-To: <214819@nixpkgs.nixlore.dev>
References: <214819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214819#issuecomment-2257589437
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who just want the scx patches I have a open PR (https://github.com/NixOS/nixpkgs/pull/331014) for `linuxPackages_scx`. The kernel uses `scx` patches from the CachyOS repo though, as the official patches are not updated regularly.

I'll add the modules later if that PR is merged.
