From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-show-asm: init at 0.1.24
Date: Mon, 17 Oct 2022 14:07:26 +0000
Message-ID: <196390.rc997110222@nixpkgs.nixlore.dev>
In-Reply-To: <196390@nixpkgs.nixlore.dev>
References: <196390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196390#discussion_r997110222
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-show-asm/test-add.nix b/pkgs/development/tools/rust/cargo-show-asm/test-add.nix
> @@ -0,0 +1,19 @@
> +# Test the basic usage of cargo-asm on x86_64.

perhaps making a directory here would be more readable?
