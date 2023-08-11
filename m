From: "wriver4" <wriver4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 23.05 builds but won't boot
Date: Fri, 11 Aug 2023 00:39:38 +0000
Message-ID: <248293.c1674090711@nixpkgs.nixlore.dev>
In-Reply-To: <248293@nixpkgs.nixlore.dev>
References: <248293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248293#issuecomment-1674090711
X-GitHub-Login: wriver4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 UNIT                LOAD   ACTIVE SUB    DESCRIPTION
● var-lib-lxcfs.mount loaded failed failed /var/lib/lxcfs

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.
1 loaded units listed.

for future reference what logs would you like to see? 
FWIW Only been nixing for a couple weeks. Should of caught that one though.
