From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruff-lsp: init at 0.0.24
Date: Fri, 21 Apr 2023 09:13:00 +0000
Message-ID: <214720.c1517526382@nixpkgs.nixlore.dev>
In-Reply-To: <214720@nixpkgs.nixlore.dev>
References: <214720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214720#issuecomment-1517526382
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it was due to sandbox, since sandbox is usually enabled on Linux and disabled on macOS. Which implies, for example, that network access is only disabled under Linux.
> 
> If this is the case, I guess there's nothing we can do in the Nix expressions to work around the failure.

Does it work for you without disabling sandbox ?
