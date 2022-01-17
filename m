From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `No such file or directory` during postInstall hook of a derivation
Date: Mon, 17 Jan 2022 08:57:42 +0000
Message-ID: <148383.c1014281181@nixpkgs.nixlore.dev>
In-Reply-To: <148383@nixpkgs.nixlore.dev>
References: <148383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148383#issuecomment-1014281181
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-store --verify --check-contents --repair` should help then
