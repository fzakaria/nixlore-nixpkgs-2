From: "juanpicado" <juanpicado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `verdaccio` npm registry
Date: Tue, 29 Apr 2025 11:26:04 +0000
Message-ID: <232762.c2838458046@nixpkgs.nixlore.dev>
In-Reply-To: <232762@nixpkgs.nixlore.dev>
References: <232762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232762#issuecomment-2838458046
X-GitHub-Login: juanpicado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  but yarn, and more specifically it uses pnp for module resolution

If that's a blocker, might have a fix switching to yarn node_linker instead pnp. Would that help?
