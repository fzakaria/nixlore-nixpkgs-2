From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdfind: 1.4.1 -> 1.5.0
Date: Sun, 05 Sep 2021 08:54:47 +0000
Message-ID: <136764.r746628522@nixpkgs.nixlore.dev>
In-Reply-To: <136764@nixpkgs.nixlore.dev>
References: <136764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136764#pullrequestreview-746628522
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/136764#issuecomment-913112588)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-136764]$ ./results/rdfind/bin/rdfind 
Usage: rdfind [options] FILE ...

Finds duplicate files recursively in the given FILEs (directories),
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
