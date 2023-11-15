From: "FredM7" <FredM7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: xwayland video bridge
Date: Wed, 15 Nov 2023 15:15:47 +0000
Message-ID: <222741.c1812725743@nixpkgs.nixlore.dev>
In-Reply-To: <222741@nixpkgs.nixlore.dev>
References: <222741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222741#issuecomment-1812725743
X-GitHub-Login: FredM7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is the wrong place to post, please let me know.

I can see the package here under `unstable`

https://search.nixos.org/packages?channel=unstable&show=xwaylandvideobridge&from=0&size=50&sort=relevance&type=packages&query=xwaylandvideobridge

However I'm getting the following error after adding to systemPackages when switching:
```
...
error: undefined variable 'xwaylandvideobridge'
       at /nix/store/s6j4damx0bxqm1cybmi7iyf3irx565n7-source/configuration.nix:362:3:
...
```
