From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Fri, 18 Aug 2023 12:54:42 +0000
Message-ID: <249502.c1683878991@nixpkgs.nixlore.dev>
In-Reply-To: <249502@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#issuecomment-1683878991
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thought: we may use https://github.com/influxdata/influxdb-client-python of other sdks instead of the cli, which would be easier/more readable than bash
