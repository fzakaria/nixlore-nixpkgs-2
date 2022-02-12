From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.requests_oauthlib: 1.3.0 -> 1.3.1
Date: Sat, 12 Feb 2022 16:38:38 +0000
Message-ID: <159553.r880870808@nixpkgs.nixlore.dev>
In-Reply-To: <159553@nixpkgs.nixlore.dev>
References: <159553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159553#pullrequestreview-880870808
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

msrest still has old reference:
```
pkgs/development/python-modules/msrest/default.nix:1:1 called without required argument 'requests_oauthlib'
```
