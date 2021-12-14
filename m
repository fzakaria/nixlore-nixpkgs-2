From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hslua: disable tests when building with musl
Date: Tue, 14 Dec 2021 05:05:19 +0000
Message-ID: <150640.c993161663@nixpkgs.nixlore.dev>
In-Reply-To: <150640@nixpkgs.nixlore.dev>
References: <150640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150640#issuecomment-993161663
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsMusl.haskellPackages.hslua

@ofborg build haskellPackages.hslua
