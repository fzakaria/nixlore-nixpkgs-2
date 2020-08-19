From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vainfo failed to initialize (__clock_nanosleep)
Date: Wed, 19 Aug 2020 13:36:23 +0000
Message-ID: <95769.c676369962@nixpkgs.nixlore.dev>
In-Reply-To: <95769@nixpkgs.nixlore.dev>
References: <95769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95769#issuecomment-676369962
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-673402072, this should be another instance of that problem (e.g. if you've installed `libva-utils` from another channel or via `nix-env`).
