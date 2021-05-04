From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metadata-cleaner: 1.0.5 -> 1.0.6
Date: Tue, 04 May 2021 11:27:12 +0000
Message-ID: <121666.r651131752@nixpkgs.nixlore.dev>
In-Reply-To: <121666@nixpkgs.nixlore.dev>
References: <121666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121666#pullrequestreview-651131752
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121666#issuecomment-831869303)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-121666]$ ./results/metadata-cleaner/bin/metadata-cleaner -h
Usage:
  metadata-cleaner [OPTION…]

Help Options:
  -h, --help                 Show help options                                                                                                                                                                           
[...]                
```

Change looks good to me. GUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
