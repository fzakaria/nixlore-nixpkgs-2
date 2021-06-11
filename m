From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 10:16:19 +0000
Message-ID: <113661.c859473905@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-859473905
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not in favor of `switch`. Please just use `if`, it's idiomatic and easy to understand. Perhaps a switch construct could be added to the Nix language, but the standard library is not the right place to fix language defects.

Are you not in favor of both `switch` and  `switchIf`, or just `switch`?
