From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: 3.1.7 -> 3.1.8
Date: Tue, 23 Feb 2021 14:08:35 +0000
Message-ID: <114107.r596371555@nixpkgs.nixlore.dev>
In-Reply-To: <114107@nixpkgs.nixlore.dev>
References: <114107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114107#pullrequestreview-596371555
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114107#issuecomment-784226563)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114107]$ ./results/ticker/bin/ticker -v
ticker version v0.0.0     
^C
```

Looks good to me. UI works. Adding the version to the output would be nice.
