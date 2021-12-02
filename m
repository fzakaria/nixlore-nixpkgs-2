From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add depsHostHost splicing
Date: Thu, 02 Dec 2021 13:42:20 +0000
Message-ID: <147983.c984638636@nixpkgs.nixlore.dev>
In-Reply-To: <147983@nixpkgs.nixlore.dev>
References: <147983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147983#issuecomment-984638636
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't we also need to change these two inconsistent parts?
https://github.com/NixOS/nixpkgs/blob/d60631d4cad868de330d81796f4ced1bb91edba7/pkgs/top-level/splice.nix#L54-L57
https://github.com/NixOS/nixpkgs/blob/d60631d4cad868de330d81796f4ced1bb91edba7/pkgs/top-level/splice.nix#L81-L86
