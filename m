From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5/qtwebchannel.nix: omit $bin output if cross
Date: Sat, 18 Mar 2023 15:40:39 +0000
Message-ID: <220316.c1474881356@nixpkgs.nixlore.dev>
In-Reply-To: <220316@nixpkgs.nixlore.dev>
References: <220316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220316#issuecomment-1474881356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there are no files in $out/bin why do we even have the bin output? The files seem to be wrong there in the first place.
