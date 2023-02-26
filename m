From: "mnlnms" <mnlnms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Sun, 26 Feb 2023 11:54:44 +0000
Message-ID: <207552.c1445341694@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1445341694
X-GitHub-Login: mnlnms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> xorg-video-amdgpu version 23.0.0 just got released with the mentioned patch.
> 
> If I see correctly [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/x11/xorg/default.nix#L2221-L2234), it is still at 21.0.0?

Am I right, when i say: 
When I do an overlay with pulling in xorg-video-amdgpu version 23.0.0 i dont need „modesetting“ anymore ?
Or has this nothing to do with it ?
