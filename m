From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: update homepage
Date: Thu, 02 Feb 2023 14:21:08 +0000
Message-ID: <214188.rc1094594659@nixpkgs.nixlore.dev>
In-Reply-To: <214188.patch.ab158ca8d7d2@nixpkgs.nixlore.dev>
References: <214188@nixpkgs.nixlore.dev> <214188.patch.ab158ca8d7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214188#discussion_r1094594659
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
> @@ -149,8 +149,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "A free and open source, mature, fast and robust network threat detection engine";
> -    homepage = "https://suricata-ids.org";
> +    description = "Free and open source, mature, fast and robust network threat detection engine";

`A free` is fine. It is actually more correct IMO.
