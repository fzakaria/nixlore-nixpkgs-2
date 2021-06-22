From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beats: init at 1.0
Date: Tue, 22 Jun 2021 06:31:12 +0000
Message-ID: <127676.r689106336@nixpkgs.nixlore.dev>
In-Reply-To: <127676@nixpkgs.nixlore.dev>
References: <127676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127676#pullrequestreview-689106336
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/127676#issuecomment-865634825)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-127676]$ ./results/beats/bin/beats 
@310.68
```

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
