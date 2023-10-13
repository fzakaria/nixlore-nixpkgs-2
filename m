From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smtprelay: init at 1.10.0
Date: Fri, 13 Oct 2023 11:22:17 +0000
Message-ID: <245707.r1676274253@nixpkgs.nixlore.dev>
In-Reply-To: <245707@nixpkgs.nixlore.dev>
References: <245707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245707#pullrequestreview-1676274253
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
- [x] package builds (see ew/pr-245707-1]$ ./results/smtprelay/bin/smtprelay -version
smtprelay/v1.10.0 (unknown)
)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-245707-1]$ ./results/smtprelay/bin/smtprelay -version
smtprelay/v1.10.0 (unknown)
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
