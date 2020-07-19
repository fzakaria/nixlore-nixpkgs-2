From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Sun, 19 Jul 2020 02:04:19 +0000
Message-ID: <93365.rc456848274@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456847364@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456847364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456848274
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/init.toml b/pkgs/applications/editors/spacevim/init.toml
> @@ -0,0 +1,61 @@
> [...]
> +[[layers]]
> +    name = 'lang#java'
> +[[layers]]
> +    name = 'lang#kotlin'
> +[[layers]]
> +    name = 'lang#sh'
> +[[layers]]
> +    name = 'lang#html'

Fixed & rebased
