From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocl-icd: fix ICD vendor path for NixOS
Date: Tue, 09 Nov 2021 20:45:54 +0000
Message-ID: <145150.c964528654@nixpkgs.nixlore.dev>
In-Reply-To: <145150@nixpkgs.nixlore.dev>
References: <145150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145150#issuecomment-964528654
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes. My nix-shell still followed nixos-unstable, it slipped my mind. Can confirm that If I set my nix-channel to this commit it works!
