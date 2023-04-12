From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing Nux
Date: Wed, 12 Apr 2023 07:38:16 +0000
Message-ID: <225591.c1504808324@nixpkgs.nixlore.dev>
In-Reply-To: <225591@nixpkgs.nixlore.dev>
References: <225591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225591#issuecomment-1504808324
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's effectively unmaintained but `nix-command` is still experimental, so there could still a place for nux for some users.

I'd just keep it in and perhaps remove it when `nix-command` is stable. Just shoot a PR removing its expressions.
