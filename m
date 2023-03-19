From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: fix invalid version number
Date: Sun, 19 Mar 2023 11:21:16 +0000
Message-ID: <222004.c1475216530@nixpkgs.nixlore.dev>
In-Reply-To: <222004@nixpkgs.nixlore.dev>
References: <222004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222004#issuecomment-1475216530
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[kranzes@pongo ~/devel/nixpkgs]$ (tailscale-version) nix run .#tailscale -- --version
1.38.1
  go version: go1.20.2
```
