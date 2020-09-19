From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.junos_eznc: fix build by packaging missing dependencies
Date: Sat, 19 Sep 2020 10:29:43 +0000
Message-ID: <98253.c695196378@nixpkgs.nixlore.dev>
In-Reply-To: <98253@nixpkgs.nixlore.dev>
References: <98253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98253#issuecomment-695196378
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, WFM macos 10.14 & linux x86_64

@ofborg build python37Packages.junos_eznc python38Packages.junos_eznc python27Packages.textfsm python27Packages.yamlordereddictloader
