From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crabz: init at 0.7.2
Date: Sun, 10 Oct 2021 09:07:26 +0000
Message-ID: <141146.r775647075@nixpkgs.nixlore.dev>
In-Reply-To: <141146@nixpkgs.nixlore.dev>
References: <141146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141146#pullrequestreview-775647075
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/141146#issuecomment-939435542)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-141146]$ ./results/crabz/bin/crabz 
[2021-10-10T09:06:18Z INFO  crabz] Compressing (gzip) with 4 threads at compression level 6.
^C
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
