From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: nixpkgs.config.librewolf.enablePlasmaBrowserIntegration does not work
Date: Wed, 04 Oct 2023 02:40:24 +0000
Message-ID: <233568.c1746041498@nixpkgs.nixlore.dev>
In-Reply-To: <233568@nixpkgs.nixlore.dev>
References: <233568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233568#issuecomment-1746041498
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake, I had [`nixpkgs.pkgs`](https://search.nixos.org/options?show=nixpkgs.pkgs) set which disables `nixpkgs.config`.
