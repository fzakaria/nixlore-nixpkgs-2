From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 1.7.3 -> 2.0.2
Date: Thu, 08 Sep 2022 19:39:14 +0000
Message-ID: <190144.rc966354480@nixpkgs.nixlore.dev>
In-Reply-To: <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
References: <190144@nixpkgs.nixlore.dev> <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190144#discussion_r966354480
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -1,5 +1,4 @@
>  { lib

5. Is there some reason echidna is not on Hackage?  Could you upload it to hackage?  That way, you wouldn't have to maintain this file here, but it would get updated automatically with the rest of the Haskell packages in Nixpkgs.
