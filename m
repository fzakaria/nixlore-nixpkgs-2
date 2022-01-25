From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: add meta.mainProgram
Date: Tue, 25 Jan 2022 13:32:03 +0000
Message-ID: <156629.c1021186301@nixpkgs.nixlore.dev>
In-Reply-To: <156629@nixpkgs.nixlore.dev>
References: <156629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156629#issuecomment-1021186301
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the `nix run nixpkgs#coq` subcommand, Nix defaults to using the binary name but the `coq` command does not exist.
