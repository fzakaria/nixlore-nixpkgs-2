From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Sun, 25 Jun 2023 01:28:17 +0000
Message-ID: <237544.c1605811516@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1605811516
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka I understand this is not your ideal scenario, but do you want to modify the current PR to put the requires option behind a createLocally conditional ? It improves the status quo, I think you would agree. I'm happy to do it as well if you would rather not, no worries at all.
