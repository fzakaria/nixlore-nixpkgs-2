From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filezilla: 3.51.0 -> 3.52.2
Date: Sat, 30 Jan 2021 17:42:56 +0000
Message-ID: <111213.r579786473@nixpkgs.nixlore.dev>
In-Reply-To: <111213@nixpkgs.nixlore.dev>
References: <111213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111213#pullrequestreview-579786473
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111213#issuecomment-770249103)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111213]$ ./results/filezilla/bin/filezilla -v
Reading locale option from /home/fab/.config/filezilla/filezilla.xml
FileZilla 3.52.2, compiled on 2021-01-18
[...]
```

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
