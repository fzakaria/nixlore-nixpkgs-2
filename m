From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Tue, 21 Mar 2023 15:31:10 +0000
Message-ID: <221229.r1350772946@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#pullrequestreview-1350772946
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

First off: Thanks a lot for working on this @euank.

I've tested this PR using `nix run 'github:NixOS/nixpkgs/refs/pull/221229/head#anki'` and I successfully tested the following:
* Updating add-ons
* Synchronizing with ankiweb
* Studying cards that contain images

I don't have cards with any other media but for my purposes this version seems to work fine!

Reviewed-by: bennyandresen <bennyandresen@users.noreply.github.com>
