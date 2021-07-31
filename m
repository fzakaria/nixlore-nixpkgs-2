From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.apple_sdk.sdk doesn't exist on aarch64
Date: Sat, 31 Jul 2021 11:44:28 +0000
Message-ID: <131791.c890336029@nixpkgs.nixlore.dev>
In-Reply-To: <131791@nixpkgs.nixlore.dev>
References: <131791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131791#issuecomment-890336029
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got webkitgtk to build successfully with this [series of patches](https://github.com/angustrau/nixpkgs/commits/webkit-aarch64-darwin)! I'm pretty new to nix and macOS in general, so I would love a review and some advice on how I can split this up into PRs.
