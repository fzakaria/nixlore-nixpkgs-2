From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mtp: init
Date: Thu, 31 Mar 2022 19:58:08 +0000
Message-ID: <153470.c1085041061@nixpkgs.nixlore.dev>
In-Reply-To: <153470@nixpkgs.nixlore.dev>
References: <153470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153470#issuecomment-1085041061
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault @Ma27

I've used the lesser known `virtualisation.qemu.package` to fix this PR before Qemu 7.0.0 comes out. So now this should be valid and can be merged.
