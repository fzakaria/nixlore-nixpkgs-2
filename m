From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-08-28 -> 2021-09-01
Date: Wed, 01 Sep 2021 21:02:27 +0000
Message-ID: <136384.r744405052@nixpkgs.nixlore.dev>
In-Reply-To: <136384@nixpkgs.nixlore.dev>
References: <136384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136384#pullrequestreview-744405052
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/136384#issuecomment-910747669)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-136384]$ ./results/exploitdb/bin/searchsploit 
  Usage: searchsploit [options] term1 [term2] ... [termN]

==========
 Examples 
==========
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
