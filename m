From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-gtk-theme: init at 2021-06-23
Date: Thu, 24 Jun 2021 19:17:57 +0000
Message-ID: <127947.rc658218993@nixpkgs.nixlore.dev>
In-Reply-To: <127947.rc657755792@nixpkgs.nixlore.dev>
References: <127947@nixpkgs.nixlore.dev> <127947.rc657755792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127947#discussion_r658218993
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/whitesur/default.nix b/pkgs/data/themes/whitesur/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "075fw57mv6zadq4dryn8bg2b3vq8inmisq18s758cv53pprxh9hw";
> +  };
> +
> +  nativeBuildInputs = [
> +    glib
> +    libxml2
> +    sassc
> +    sudo

Done.
