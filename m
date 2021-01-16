From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.uamqp: Fix build on darwin
Date: Sat, 16 Jan 2021 15:52:24 +0000
Message-ID: <109538.c761585812@nixpkgs.nixlore.dev>
In-Reply-To: <109538@nixpkgs.nixlore.dev>
References: <109538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109538#issuecomment-761585812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109538` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.azure-servicebus

5 packages built:

- python37Packages.azure-servicebus
- python37Packages.uamqp
- python38Packages.azure-servicebus
- python38Packages.uamqp
- python39Packages.uamqp
