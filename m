From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 6.1.0 -> 7.0.0
Date: Fri, 18 Feb 2022 08:37:35 +0000
Message-ID: <160578.r886970681@nixpkgs.nixlore.dev>
In-Reply-To: <160578@nixpkgs.nixlore.dev>
References: <160578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160578#pullrequestreview-886970681
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/160578#issuecomment-1044141514)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-160578]$ ./results/findomain/bin/findomain 
Findomain 7.0.0
Eduard Tolosa <edu4rdshl@protonmail.com>
The fastest and cross-platform subdomain enumerator, do not waste your time.

USAGE:
    findomain [FLAGS] [OPTIONS]
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
