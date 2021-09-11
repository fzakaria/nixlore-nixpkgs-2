From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enum4linux-ng: 1.0.1 -> 1.1.0
Date: Sat, 11 Sep 2021 16:22:49 +0000
Message-ID: <137394.r751930282@nixpkgs.nixlore.dev>
In-Reply-To: <137394@nixpkgs.nixlore.dev>
References: <137394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137394#pullrequestreview-751930282
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/137394#issuecomment-917432788)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-137394]$ ./results/enum4linux-ng/bin/enum4linux-ng 192.168.1.1
ENUM4LINUX - next generation

 ==========================
|    Target Information    |
 ==========================
[*] Target ........... 192.168.1.1
[*] Username ......... ''
[*] Random Username .. 'nteemqlc'
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
