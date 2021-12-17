From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 17 Dec 2021 13:56:42 +0000
Message-ID: <151082.c996741482@nixpkgs.nixlore.dev>
In-Reply-To: <151082@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#issuecomment-996741482
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can add a `boot.isVM` option, in the spirit of `boot.isContainer`?
