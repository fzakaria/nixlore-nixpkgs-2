From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/testing: restrict arguments to makeTest
Date: Mon, 21 Mar 2022 21:29:54 +0000
Message-ID: <164660.c1074440033@nixpkgs.nixlore.dev>
In-Reply-To: <164660@nixpkgs.nixlore.dev>
References: <164660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164660#issuecomment-1074440033
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test without-nix installer.simple

@ofborg test caddy ceph-multi-node chromium cri-o

@ofborg test  gitolite-fcgiwrap jitsi-meet misc rstudio-server

@ofborg test step-ca tor without-nix
