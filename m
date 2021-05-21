From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_12: init
Date: Fri, 21 May 2021 03:13:51 +0000
Message-ID: <123774.c845620791@nixpkgs.nixlore.dev>
In-Reply-To: <123774@nixpkgs.nixlore.dev>
References: <123774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123774#issuecomment-845620791
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw in case people are interested in trying elixir 1.12 in their app. For phoenix apps, I just discovered that there is a need for `libstdc++`, if it can save time to others.
https://github.com/phoenixframework/phoenix/pull/4334
