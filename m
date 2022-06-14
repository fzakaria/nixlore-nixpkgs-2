From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/resolved.nix: Add services.resolved.dnsovertls
Date: Tue, 14 Jun 2022 23:31:13 +0000
Message-ID: <176922.c1155806153@nixpkgs.nixlore.dev>
In-Reply-To: <176922@nixpkgs.nixlore.dev>
References: <176922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176922#issuecomment-1155806153
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a breaking change for users who previously specified `DNSOverTLS=true` in extra config? I’m not sure about the semantics of INI files.
