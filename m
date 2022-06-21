From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis, qgis-ltr: bump qgis to 3.26 feature release, ltr to 3.22.8 point release
Date: Tue, 21 Jun 2022 13:26:27 +0000
Message-ID: <178021.c1161747485@nixpkgs.nixlore.dev>
In-Reply-To: <178021@nixpkgs.nixlore.dev>
References: <178021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178021#issuecomment-1161747485
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen it's not, but I don't think it's related to this PR. Per the [log](https://logs.nix.ci/?key=nixos/nixpkgs.178021&attempt_id=09a3db5b-dd38-4b6f-8810-77ebfb74a975), grass is what's failing to build, but it also built fine two days ago and isn't changing here: https://hydra.nixos.org/build/180649592
