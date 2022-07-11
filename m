From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Mon, 11 Jul 2022 11:56:55 +0000
Message-ID: <165183.c1180319470@nixpkgs.nixlore.dev>
In-Reply-To: <165183@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#issuecomment-1180319470
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this is a package and not a module, I'm pretty sure it's not possible to use `config.services.postgresql.package`.
