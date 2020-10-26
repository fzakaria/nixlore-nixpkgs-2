From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: fix cross compilation for _rpi kernels
Date: Mon, 26 Oct 2020 16:44:10 +0000
Message-ID: <99378.c716676368@nixpkgs.nixlore.dev>
In-Reply-To: <99378@nixpkgs.nixlore.dev>
References: <99378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99378#issuecomment-716676368
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR solves the cross-compiling problem for at least one devicetree overlays (as discussed in the discourse thread), so from my side it would make sense to merge it. (Right now using it with a local checkout that is rebased onto master).
