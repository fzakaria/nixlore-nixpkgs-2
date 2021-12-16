From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cleanup2
Date: Thu, 16 Dec 2021 05:26:26 +0000
Message-ID: <145410.rc770233811@nixpkgs.nixlore.dev>
In-Reply-To: <145410.patch.079f9e9cec0b@nixpkgs.nixlore.dev>
References: <145410@nixpkgs.nixlore.dev> <145410.patch.079f9e9cec0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145410#discussion_r770233811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fbterm/default.nix b/pkgs/os-specific/linux/fbterm/default.nix
> @@ -51,7 +46,6 @@ stdenv.mkDerivation {
>    ];

Would be also nice to move patches after sources.
