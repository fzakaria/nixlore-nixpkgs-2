From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Thu, 23 Jun 2022 01:48:05 +0000
Message-ID: <178557.rc904447011@nixpkgs.nixlore.dev>
In-Reply-To: <178557.patch.1078d4693534@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev> <178557.patch.1078d4693534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#discussion_r904447011
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/vendored.nix b/pkgs/applications/misc/koreader/vendored.nix
> @@ -0,0 +1,233 @@
> +# The bad news: the contents of this file are updated by hand because
> +# the upstream data are in "cmake syntax" for which there does not

Do you believe that even a Perl quick&dirty script would be harder and error-prone? Just out of curiousity.
