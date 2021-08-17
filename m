From: "l3gacyb3ta" <l3gacyb3ta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gay: init at 1.2.8
Date: Tue, 17 Aug 2021 13:24:03 +0000
Message-ID: <134375.rc690366476@nixpkgs.nixlore.dev>
In-Reply-To: <134375.rc689997339@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev> <134375.rc689997339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375#discussion_r690366476
X-GitHub-Login: l3gacyb3ta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/ms-jpq/gay";
> +    description = "Colour your text / terminal to be more gay.";
> +    longDescription = ''
> +      Colour your text / terminal to be more gay.
> +      Gayer version of lolcat.
> +    '';
> +    license = licenses.publicDomain;

Done! Should be in next commit.
