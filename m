From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-twirp_typescript: updated to latest (last) version
Date: Mon, 26 Jun 2023 13:28:50 +0000
Message-ID: <198269.c1607479255@nixpkgs.nixlore.dev>
In-Reply-To: <198269@nixpkgs.nixlore.dev>
References: <198269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198269#issuecomment-1607479255
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and by the way you also have to do a rebase because of the mege conflict in ` maintainers/maintainer-list.nix ` this is normally quite straight forward, sync your github fork, do a git pull in your local repo, then `git rebase master` and then force push the updated version.
