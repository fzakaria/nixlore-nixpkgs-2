From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for vscode-extensions.ms-vscode-remote.remote-containers
Date: Mon, 13 Feb 2023 22:46:36 +0000
Message-ID: <182397.c1428807320@nixpkgs.nixlore.dev>
In-Reply-To: <182397@nixpkgs.nixlore.dev>
References: <182397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182397#issuecomment-1428807320
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems to be working fine now without any modifications.

I'll close this as it can be added with `pkgs.vscode-utils.extensionsFromVscodeMarketplace`.
