From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `No such file or directory` during postInstall hook of a derivation
Date: Mon, 06 Dec 2021 17:36:03 +0000
Message-ID: <148383.c986999360@nixpkgs.nixlore.dev>
In-Reply-To: <148383@nixpkgs.nixlore.dev>
References: <148383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148383#issuecomment-986999360
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't look like a nixpkgs issue. Try running `nix-store --verify --check-contents`
