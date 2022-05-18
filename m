From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: revert #172850 for nix
Date: Wed, 18 May 2022 18:30:24 +0000
Message-ID: <173522.c1130369950@nixpkgs.nixlore.dev>
In-Reply-To: <173522@nixpkgs.nixlore.dev>
References: <173522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173522#issuecomment-1130369950
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should have a way to disable the update script from updating certain languages until a flag is removed, or put a warning in the update instructions about which grammars to revert, since people will periodically do grammar updates.
