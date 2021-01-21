From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php73Extensions.maxminddb: 1.8.0 -> 1.9.0
Date: Thu, 21 Jan 2021 18:20:02 +0000
Message-ID: <110250.c764844099@nixpkgs.nixlore.dev>
In-Reply-To: <110250@nixpkgs.nixlore.dev>
References: <110250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110250#issuecomment-764844099
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does bump for all versions, but there's no good way to label that I think since it would be for `php73Extensions, php74Extensions, php80Extensions`. The best way would be to say `phpExtensions`, but that's currently `php74Extensions` so that's not entirely true either.

I guess python has the same "problem".

cc @ryantm
