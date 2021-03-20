From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gophernotes: 0.7.1 -> 0.7.2
Date: Sat, 20 Mar 2021 13:08:06 +0000
Message-ID: <116930.r616911273@nixpkgs.nixlore.dev>
In-Reply-To: <116930@nixpkgs.nixlore.dev>
References: <116930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116930#pullrequestreview-616911273
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116930#issuecomment-803311683)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116930]$ ./results/gophernotes/bin/gophernotes -h
Usage of ./results/gophernotes/bin/gophernotes:
  -quickchecks int
        The default number of iterations for each check (default 100)
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
