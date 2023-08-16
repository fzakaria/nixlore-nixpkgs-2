From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Wed, 16 Aug 2023 09:42:01 +0000
Message-ID: <249211.c1680289804@nixpkgs.nixlore.dev>
In-Reply-To: <249211@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#issuecomment-1680289804
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure we could do that, but how would you propose to make this simpler? Since there's no first class provisioning in influx there'll always be a lot of "manual" work to get it done

That's why I said "figure out", maybe ansible, maybe terraform, surely there can be better ways than the current scripting.
