From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Fri, 18 Aug 2023 12:24:32 +0000
Message-ID: <249211.c1683842552@nixpkgs.nixlore.dev>
In-Reply-To: <249211@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#issuecomment-1683842552
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `passwordFile` and `tokenFile` options are used even if provisioning is not enabled. Is this intentional?

Oops that's not.
