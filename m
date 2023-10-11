From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supersonic: add darwin support
Date: Wed, 11 Oct 2023 18:04:49 +0000
Message-ID: <260484.c1758209638@nixpkgs.nixlore.dev>
In-Reply-To: <260484@nixpkgs.nixlore.dev>
References: <260484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260484#issuecomment-1758209638
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, using 11.0 breaks the `pkgs/by-name` check (because it's `darwin.apple_sdk_11_0.callPackage` instead of just plain `callPackage`). Rock, meet hard place.

How?
