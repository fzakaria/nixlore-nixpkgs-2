From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-fmt: 1.0.0 -> 1.1.0
Date: Sun, 21 Feb 2021 19:11:48 +0000
Message-ID: <113939.r594870992@nixpkgs.nixlore.dev>
In-Reply-To: <113939@nixpkgs.nixlore.dev>
References: <113939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113939#pullrequestreview-594870992
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113939#issuecomment-782908814)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113939]$ ./results/nixpkgs-fmt/bin/nixpkgs-fmt -h
nixpkgs-fmt 1.1.0
Format Nix code
[...]     
```

Looks good to me beside the unused import.
