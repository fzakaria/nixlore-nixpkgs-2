From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.1.5 -> 2.1.6
Date: Tue, 24 Aug 2021 07:06:02 +0000
Message-ID: <135495.r736866686@nixpkgs.nixlore.dev>
In-Reply-To: <135495@nixpkgs.nixlore.dev>
References: <135495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135495#pullrequestreview-736866686
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135495#issuecomment-904377736)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135495]$ ./results/chezmoi/bin/chezmoi state
Description:
  Manipulate the persistent state.

Usage:
  chezmoi state [command]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
