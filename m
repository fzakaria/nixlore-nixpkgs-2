From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creduce: 2.9.0 -> 2.10.0
Date: Sat, 20 Nov 2021 02:30:25 +0000
Message-ID: <146723.c974578479@nixpkgs.nixlore.dev>
In-Reply-To: <146723@nixpkgs.nixlore.dev>
References: <146723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146723#issuecomment-974578479
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with basic `small.c` example on their website, FWIW: https://embed.cs.utah.edu/creduce/using/ :heavy_check_mark: .

(NixOS users will want to use `#!/bin/sh` or similar not `#!/bin/bash`, but otherwise as written should be fine :)).
