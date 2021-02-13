From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsjed: init at 0.3
Date: Sat, 13 Feb 2021 02:20:06 +0000
Message-ID: <112959.rc575605812@nixpkgs.nixlore.dev>
In-Reply-To: <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev> <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959#discussion_r575605812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    description = "Zscheile data split semi-steganography tool";
> +    # https://github.com/zserik/portage-zscheile/blob/ea553888fff7f9728d60082e224fd808f2a8924d/media-metad/zsjed/metadata.xml
> +    longDescription = ''
> +      zsjed is a data split semi-steganography tool.
> +      It splits a file and pastes these parts
> +      at the end of many other files, recoverable.
> +    '';
> +    # https://github.com/zserik/portage-zscheile/blob/ea553888fff7f9728d60082e224fd808f2a8924d/eclass/zs-minimal.eclass

```suggestion
```
