From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trinity Desktop Environment
Date: Mon, 11 Jan 2021 13:38:08 +0000
Message-ID: <108967.c757956174@nixpkgs.nixlore.dev>
In-Reply-To: <108967@nixpkgs.nixlore.dev>
References: <108967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108967#issuecomment-757956174
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/pull/18715

Also, I would not set your hope on being able to use the Nix packages on other distros. Applications might work but desktop environment will require plumbing outside of Nix packages (e.g. in NixOS module or other similar mechanism).
