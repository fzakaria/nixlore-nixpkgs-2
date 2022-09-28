From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.elastic-transport: init at 8.4.0; python3Packages.elasticsearch: 7.16.3 -> 8.4.2
Date: Wed, 28 Sep 2022 00:08:16 +0000
Message-ID: <192340.c1260200201@nixpkgs.nixlore.dev>
In-Reply-To: <192340@nixpkgs.nixlore.dev>
References: <192340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192340#issuecomment-1260200201
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks elasticsearch-dsl, which is stuck in the 7.x world.
