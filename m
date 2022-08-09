From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest fails to build on aarch64-darwin
Date: Tue, 09 Aug 2022 08:21:10 +0000
Message-ID: <185725.c1209067823@nixpkgs.nixlore.dev>
In-Reply-To: <185725@nixpkgs.nixlore.dev>
References: <185725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185725#issuecomment-1209067823
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AxelTLarsson We'd happily accept PRs fixing this if you can figure out why `configurator-pg` is marked broken (and why `postgrest` is marked broken), and how to fix it.
