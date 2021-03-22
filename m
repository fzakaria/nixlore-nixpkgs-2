From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Mon, 22 Mar 2021 13:43:17 +0000
Message-ID: <117217.c804071496@nixpkgs.nixlore.dev>
In-Reply-To: <117217@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#issuecomment-804071496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to install [macFUSE](https://osxfuse.github.io) (formerly osxfuse) outside of Nix. macFUSE isn't packaged in Nix because it requires a kernel extension to function.

Can you please add this information into the longDescription?
