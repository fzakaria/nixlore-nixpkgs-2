From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: fix cross
Date: Thu, 16 Feb 2023 08:48:30 +0000
Message-ID: <216596.c1432722543@nixpkgs.nixlore.dev>
In-Reply-To: <216596@nixpkgs.nixlore.dev>
References: <216596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216596#issuecomment-1432722543
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


A note on doing `go build build.go` then `./build`, on my machine I got a `Permission denied` error when trying to run `./build`. That's why I created another binary on my comments in the issue. I'm not familiar with nix and go, so it might be me doing some stuff wrong
