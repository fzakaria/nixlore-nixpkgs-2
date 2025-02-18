From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs config (e.g. allowUnfree) when using `nix profile`
Date: Tue, 18 Feb 2025 16:43:57 +0000
Message-ID: <101101.c2666266746@nixpkgs.nixlore.dev>
In-Reply-To: <101101@nixpkgs.nixlore.dev>
References: <101101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101101#issuecomment-2666266746
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seemingly does consider the configuration file when using `--impure`, so any added environment variables should be unnecessary.
