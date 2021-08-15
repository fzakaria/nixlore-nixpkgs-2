From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo-cowsay: 1.0.1 -> 1.0.3
Date: Sun, 15 Aug 2021 13:09:23 +0000
Message-ID: <134183.r730185950@nixpkgs.nixlore.dev>
In-Reply-To: <134183@nixpkgs.nixlore.dev>
References: <134183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134183#pullrequestreview-730185950
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/134183#issuecomment-899048009)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-134183]$ ./results/neo-cowsay/bin/cowsay Hello NixOS
 _____________
< Hello NixOS >
 -------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||

```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
