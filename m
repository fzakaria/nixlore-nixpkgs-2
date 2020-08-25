From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing/adding python27 derivations
Date: Tue, 25 Aug 2020 10:38:05 +0000
Message-ID: <96262.rc476350265@nixpkgs.nixlore.dev>
In-Reply-To: <96262.patch.fab9387b0e9e@nixpkgs.nixlore.dev>
References: <96262@nixpkgs.nixlore.dev> <96262.patch.fab9387b0e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96262#discussion_r476350265
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7038,3 +7048,4 @@ in {
>  });
>  
>  in fix' (extends overrides packages)

please undo this change
