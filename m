From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tran: init at 0.1.43
Date: Sun, 13 Nov 2022 10:27:02 +0000
Message-ID: <196252.r1178218771@nixpkgs.nixlore.dev>
In-Reply-To: <196252@nixpkgs.nixlore.dev>
References: <196252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196252#pullrequestreview-1178218771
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/196252#issuecomment-1312695597)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-196252]$ ./results/tran/bin/tran -h
🖥️ Securely transfer and send anything between computers with TUI.

USAGE
  tran <subcommand> [flags]
[...]
```
Looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
