From: "dmarcoux" <dmarcoux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: escript is not in $PATH
Date: Thu, 08 Dec 2022 14:28:30 +0000
Message-ID: <204781.c1342822238@nixpkgs.nixlore.dev>
In-Reply-To: <204781@nixpkgs.nixlore.dev>
References: <204781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204781#issuecomment-1342822238
X-GitHub-Login: dmarcoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I install Erlang and Elixir with `beam.packages.erlangR25.elixir_1_14`. `escript` is not in $PATH, I checked with `nix-shell -p beam.packages.erlangR25.elixir_1_14`.
