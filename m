From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chisel: 1.7.3 -> 1.7.4
Date: Thu, 28 Jan 2021 23:53:42 +0000
Message-ID: <111069.r578838419@nixpkgs.nixlore.dev>
In-Reply-To: <111069@nixpkgs.nixlore.dev>
References: <111069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111069#pullrequestreview-578838419
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111069#issuecomment-769474995)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111069]$ ./results/chisel/bin/chisel server
2021/01/29 00:52:39 server: Fingerprint pPkuvXBxcwG3QgiNgCu3bPCIvaxlzOevNdBsP1qCSWg=
2021/01/29 00:52:39 server: Listening on http://0.0.0.0:8080
^C
[...]
```

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
