From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terrascan: init at 1.2.0
Date: Mon, 28 Dec 2020 17:52:32 +0000
Message-ID: <107752.rc549431775@nixpkgs.nixlore.dev>
In-Reply-To: <107752.rc549200643@nixpkgs.nixlore.dev>
References: <107752@nixpkgs.nixlore.dev> <107752.rc549200643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107752#discussion_r549431775
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/terrascan/default.nix b/pkgs/tools/security/terrascan/default.nix
> @@ -0,0 +1,34 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, git

Thanks. Removed
