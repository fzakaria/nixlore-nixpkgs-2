From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: don't build all supportedLocales by default
Date: Fri, 29 Jul 2022 16:33:18 +0000
Message-ID: <177318.c1199692475@nixpkgs.nixlore.dev>
In-Reply-To: <177318@nixpkgs.nixlore.dev>
References: <177318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177318#issuecomment-1199692475
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is what's causing #179607, please revert this. It's causing my system to fail to build in my language, and everyone else who also uses Nixos in that language.
