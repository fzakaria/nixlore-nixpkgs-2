From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.2 -> 24.0.3
Date: Sun, 04 Jul 2021 08:29:56 +0000
Message-ID: <128544.c873546132@nixpkgs.nixlore.dev>
In-Reply-To: <128544@nixpkgs.nixlore.dev>
References: <128544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128544#issuecomment-873546132
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the nixos-install-tools is unrelated, It's probably fine to merge. I wonder if the erlang-ls failure is only on darwin.
If it is, then it's probably best to merge this and take care of the failure in a different PR.
