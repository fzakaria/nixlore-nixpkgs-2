From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clair: 4.0.5 -> 4.1.0
Date: Fri, 14 May 2021 07:42:43 +0000
Message-ID: <122940.r659598038@nixpkgs.nixlore.dev>
In-Reply-To: <122940@nixpkgs.nixlore.dev>
References: <122940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122940#pullrequestreview-659598038
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/122940#issuecomment-841073859)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-122940]$ ./results/clair/bin/clair -h
Usage of ./results/clair/bin/clair:
  -conf value
        The file system path to Clair's config file.
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
