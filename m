From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terrascan: 1.3.2 -> 1.3.3
Date: Sun, 21 Feb 2021 08:53:28 +0000
Message-ID: <113874.r594820013@nixpkgs.nixlore.dev>
In-Reply-To: <113874@nixpkgs.nixlore.dev>
References: <113874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113874#pullrequestreview-594820013
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113874#issuecomment-782822131)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113874]$ ./results/terrascan/bin/terrascan -h
Terrascan

Detect compliance and security violations across Infrastructure as Code to mitigate risk before provisioning cloud native infrastructure.
For more information, please visit https://docs.accurics.com

Usage:
  terrascan [command]
[...]     
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
