From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clair: 4.0.1 -> 4.0.2
Date: Sat, 20 Feb 2021 19:44:38 +0000
Message-ID: <113816.r594780221@nixpkgs.nixlore.dev>
In-Reply-To: <113816@nixpkgs.nixlore.dev>
References: <113816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113816#pullrequestreview-594780221
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113816#issuecomment-782738926)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113816]$ ./results/clair/bin/clair -h
Usage of ./results/clair/bin/clair:
  -conf value
        The file system path to Clair's config file.
  -mode value
        The operation mode for this server. (default combo)
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
