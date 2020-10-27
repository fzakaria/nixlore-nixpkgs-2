From: "punkeel" <punkeel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Darwin] ruby error on ripgrep install
Date: Tue, 27 Oct 2020 23:11:41 +0000
Message-ID: <101877.c717594509@nixpkgs.nixlore.dev>
In-Reply-To: <101877@nixpkgs.nixlore.dev>
References: <101877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101877#issuecomment-717594509
X-GitHub-Login: punkeel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Nix on Darwin is set to use nixpkgs-unstable by default, so that sounds right.

> ruby is required by asciidoctor.
Thanks!
