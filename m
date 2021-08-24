From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enum4linux-ng: 1.0.0 -> 1.0.1
Date: Tue, 24 Aug 2021 06:55:52 +0000
Message-ID: <135501.r736858651@nixpkgs.nixlore.dev>
In-Reply-To: <135501@nixpkgs.nixlore.dev>
References: <135501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135501#pullrequestreview-736858651
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135501#issuecomment-904372196)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135501]$ ./results/enum4linux-ng/bin/enum4linux-ng 192.168.1.1
ENUM4LINUX - next generation

 ==========================
|    Target Information    |
 ==========================
[*] Target ........... 192.168.1.1
[*] Username ......... ''
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
