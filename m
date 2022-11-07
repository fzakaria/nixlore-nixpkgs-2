From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: init module
Date: Mon, 07 Nov 2022 13:20:15 +0000
Message-ID: <199855.c1305608279@nixpkgs.nixlore.dev>
In-Reply-To: <199855@nixpkgs.nixlore.dev>
References: <199855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199855#issuecomment-1305608279
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I also ran into similar issue when running a cinnamon test on ofborg several minutes ago:

```
error: The option `nodes.machine.services.lighthouse.beacon' is used but not defined.
```

https://github.com/NixOS/nixpkgs/runs/9335707690
https://logs.nix.ci/?attempt_id=84b5a0bb-6b0e-423a-ac40-1050cdae6146&key=nixos%2Fnixpkgs.200018
