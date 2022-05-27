From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix flake check fails when pkgs.pre-commit is a dependency
Date: Fri, 27 May 2022 13:58:02 +0000
Message-ID: <174847.c1139645635@nixpkgs.nixlore.dev>
In-Reply-To: <174847@nixpkgs.nixlore.dev>
References: <174847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174847#issuecomment-1139645635
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Are you aware of a way to get around this limitation? I have all my tests written using `nix flake check` and they are currently failing due to adding this dependency.
