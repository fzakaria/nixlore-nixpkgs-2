From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: fix pkg-config cross
Date: Fri, 01 Apr 2022 08:33:08 +0000
Message-ID: <166781.c1085605803@nixpkgs.nixlore.dev>
In-Reply-To: <166781@nixpkgs.nixlore.dev>
References: <166781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166781#issuecomment-1085605803
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will ofborg build anything of these for us?

@ofborg build pkgsStatic.haskellPackages.alsa-core pkgsStatic.haskellPackages.libffi pkgsStatic.haskellPackages.Xauth
