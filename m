From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yersinia: init at 0.8.2
Date: Sat, 07 May 2022 15:09:42 +0000
Message-ID: <171857.r965339804@nixpkgs.nixlore.dev>
In-Reply-To: <171857@nixpkgs.nixlore.dev>
References: <171857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171857#pullrequestreview-965339804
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/171857#issuecomment-1120223476)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-171857]$ ./results/yersinia/bin/yersinia 
GNU yersinia 0.8.2
Try 'yersinia -h' to display the help.
[...]
```

Looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
