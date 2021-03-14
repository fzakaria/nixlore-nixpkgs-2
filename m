From: "kubek2k" <kubek2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: adding ability to disable X11 support
Date: Sun, 14 Mar 2021 22:58:20 +0000
Message-ID: <116301.c798995872@nixpkgs.nixlore.dev>
In-Reply-To: <116301@nixpkgs.nixlore.dev>
References: <116301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116301#issuecomment-798995872
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure this is a necessary feature? Seems like setting some inputs to null like for imagemagick_light in all-packages.nix is totally sufficient.

if that is the "blessed" way of dealing with those, I am fine with changing the `imagemagick_light` (which I wasn't aware of TBPH).
