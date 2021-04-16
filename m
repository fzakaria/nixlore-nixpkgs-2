From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: use yarn lockfile integrity field whenever possible
Date: Fri, 16 Apr 2021 19:06:40 +0000
Message-ID: <119522.c821499299@nixpkgs.nixlore.dev>
In-Reply-To: <119522@nixpkgs.nixlore.dev>
References: <119522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119522#issuecomment-821499299
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of which, `yarn2nix` also needs to fix invalid parsing of Git URLs without the `git+https` prefix.
