From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] primesieve: 7.5 -> 7.6
Date: Thu, 18 Mar 2021 21:59:41 +0000
Message-ID: <110262.r615908400@nixpkgs.nixlore.dev>
In-Reply-To: <110262@nixpkgs.nixlore.dev>
References: <110262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110262#pullrequestreview-615908400
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/110262#issuecomment-802332670)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-110262]$ ./results/primesieve/bin/primesieve 1000
Sieve size = 2048 KiB
Threads = 1
100%
Seconds: 0.000
Primes: 168
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
