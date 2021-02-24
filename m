From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trafficserver: init at 9.0.0
Date: Wed, 24 Feb 2021 12:42:55 +0000
Message-ID: <114116.c785049164@nixpkgs.nixlore.dev>
In-Reply-To: <114116@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116#issuecomment-785049164
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [x]  executables tested on ARCHITECTURE

Which distro did you use? I get
```
/nix/store/dgdzy2hp8iw3h9k3i04j4plb0ylmy4m7-trafficserver-9.0.0/bin/trafficserver: line 108: sed: command not found
This script needs to be ported to this OS
```
It seems like this software will be of no use on NixOS without upstream support.
