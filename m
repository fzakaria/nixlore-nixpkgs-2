From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anup: init at 0.4.0
Date: Tue, 08 Jun 2021 17:16:57 +0000
Message-ID: <126100.rc647641168@nixpkgs.nixlore.dev>
In-Reply-To: <126100.rc647583186@nixpkgs.nixlore.dev>
References: <126100@nixpkgs.nixlore.dev> <126100.rc647583186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126100#discussion_r647641168
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/anup/default.nix b/pkgs/applications/misc/anup/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "Acizza";
> +    repo = "anup";
> +    rev = version;
> +    sha256 = "sha256-4pXF4p4K8+YihVB9NdgT6bOidmQEgWXUbcbvgXJ0IDA=";
> +  };
> +
> +  buildInputs = [
> +    sqlite.dev

done
