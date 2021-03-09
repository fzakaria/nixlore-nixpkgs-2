From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rshell: 0.0.28 -> 0.0.30
Date: Tue, 09 Mar 2021 16:21:03 +0000
Message-ID: <115559.r607601041@nixpkgs.nixlore.dev>
In-Reply-To: <115559@nixpkgs.nixlore.dev>
References: <115559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115559#pullrequestreview-607601041
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115559#issuecomment-794112512)
- [ ] all depending packages build
- [ ] tested on x86_64

```bash
...ew/pr-115559]$ ./results/rshell/bin/rshell 
Welcome to rshell. Use Control-D (or the exit command) to exit rshell.

No MicroPython boards connected - use the connect command to add one
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
