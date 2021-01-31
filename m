From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/igmpproxy: Add igmpproxy module to nixos.
Date: Sun, 31 Jan 2021 23:53:41 +0000
Message-ID: <111506.c770475104@nixpkgs.nixlore.dev>
In-Reply-To: <111506@nixpkgs.nixlore.dev>
References: <111506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111506#issuecomment-770475104
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized through some more testing this evening that at boot this doesn't start properly, even with network-online.target ... will debug further.
