From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 10:00:13 +0000
Message-ID: <249502.c1689664996@nixpkgs.nixlore.dev>
In-Reply-To: <249502@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#issuecomment-1689664996
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

- Use lib.mdDoc for descriptions
- Move organizations submodule declaration to top let block
- Use /run/current-system/systemd/bin/systemctl instead of systemctl
