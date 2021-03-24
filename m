From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Wed, 24 Mar 2021 20:34:39 +0000
Message-ID: <111551.c806169010@nixpkgs.nixlore.dev>
In-Reply-To: <111551@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#issuecomment-806169010
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably why it is not working:
https://github.com/NixOS/nixpkgs/blob/1d3f0537908ab142cfd9e5aa85cc2a2f7230ce13/nixos/modules/hardware/video/amdgpu.nix#L5-L6
