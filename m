From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kitty: 0.23.1 -> 0.24.1
Date: Thu, 27 Jan 2022 20:34:34 +0000
Message-ID: <153999.c1023616678@nixpkgs.nixlore.dev>
In-Reply-To: <153999@nixpkgs.nixlore.dev>
References: <153999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153999#issuecomment-1023616678
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'll try to create a NixOS module at some point, so one just needs to set something like `programs.kitty.shell-integration.enable = true` and then everything works.
