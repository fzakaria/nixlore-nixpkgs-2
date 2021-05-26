From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goaccess: 1.4.6 -> 1.5
Date: Wed, 26 May 2021 21:35:31 +0000
Message-ID: <124543.r669561657@nixpkgs.nixlore.dev>
In-Reply-To: <124543@nixpkgs.nixlore.dev>
References: <124543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124543#pullrequestreview-669561657
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124543#issuecomment-849135089)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124543-1]$ ./results/goaccess/bin/goaccess -h

GoAccess - 1.5

Usage: goaccess [filename] [ options ... ] [-c][-M][-H][-S][-q][-d][...]
The following options can also be supplied to the command:

LOG & DATE FORMAT OPTIONS
[...]       
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
