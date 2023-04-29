From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: 2.5.0 -> 2.9.0
Date: Sat, 29 Apr 2023 20:56:16 +0000
Message-ID: <228983.r1407024991@nixpkgs.nixlore.dev>
In-Reply-To: <228983@nixpkgs.nixlore.dev>
References: <228983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228983#pullrequestreview-1407024991
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/228983#issuecomment-1528869868)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-228983]$ ./results/ssh-audit/bin/ssh-audit 
# ssh-audit v2.9.0, https://github.com/jtesta/ssh-audit

usage: ssh-audit [options] <host>

   -h,  --help             print this help
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
