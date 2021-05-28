From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.0.12 -> 2.0.13
Date: Fri, 28 May 2021 07:48:58 +0000
Message-ID: <124718.r671024857@nixpkgs.nixlore.dev>
In-Reply-To: <124718@nixpkgs.nixlore.dev>
References: <124718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124718#pullrequestreview-671024857
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124718#issuecomment-850222949)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124718]$ ./results/chezmoi/bin/chezmoi 
Manage your dotfiles across multiple diverse machines, securely

Usage:
  chezmoi [command]

Available Commands:
  add              Add an existing file, directory, or symlink to the source state
  apply            Update the destination directory to match the target state
[...]       
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
