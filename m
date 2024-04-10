From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help text for unfree outdated (and wrong)
Date: Wed, 10 Apr 2024 20:11:08 +0000
Message-ID: <116340.c2048357397@nixpkgs.nixlore.dev>
In-Reply-To: <116340@nixpkgs.nixlore.dev>
References: <116340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116340#issuecomment-2048357397
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a nix3 command using flakes, you'd have to use `--impure` to respect envvars or external config.
