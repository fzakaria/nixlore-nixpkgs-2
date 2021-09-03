From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonup: init at 0.1.4
Date: Fri, 03 Sep 2021 14:36:51 +0000
Message-ID: <135948.r746177646@nixpkgs.nixlore.dev>
In-Reply-To: <135948@nixpkgs.nixlore.dev>
References: <135948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135948#pullrequestreview-746177646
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135948#issuecomment-912584749)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135948]$ ./results/protonup/bin/protonup 
Ready to download Proton-6.16-GE-1 
Size      : 411.7 MiB 
Published : 2021-08-29
Continue? (Y/n): n
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
