From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Wed, 16 Aug 2023 10:01:34 +0000
Message-ID: <249211.c1680318282@nixpkgs.nixlore.dev>
In-Reply-To: <249211@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#issuecomment-1680318282
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> surely there can be better ways than the current scripting

I'm happy for any suggestions. Although I just couldn't come with anything simpler that doesn't involve building a influxdb client from scratch..

Anyhow, this has now been reduced to the initial setup part, the provisioning support is now tracked in #249502 (which will have to be rebased if/when this is merged). Let's continue talking over there.
