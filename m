From: "elvetemedve" <elvetemedve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: add Systemd sandboxing configuration
Date: Mon, 16 Jan 2023 18:12:52 +0000
Message-ID: <211096.c1384409177@nixpkgs.nixlore.dev>
In-Reply-To: <211096@nixpkgs.nixlore.dev>
References: <211096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211096#issuecomment-1384409177
X-GitHub-Login: elvetemedve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Thanks for taking a look. 
Sure, I've updated the commit message. 
I tested the build locally (before creating the PR) by simply running `nix-build nixos/tests/jackett.nix` which reported no errors.
