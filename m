From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dalfox: 2.5.4 -> 2.6.1
Date: Mon, 06 Dec 2021 22:21:48 +0000
Message-ID: <148993.r824550273@nixpkgs.nixlore.dev>
In-Reply-To: <148993@nixpkgs.nixlore.dev>
References: <148993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148993#pullrequestreview-824550273
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/148993#issuecomment-987293451)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-148993]$ ./results/dalfox/bin/dalfox 

    _..._
  .' .::::.   __   _   _    ___ _ __ __
 :  :::::::: |  \ / \ | |  | __/ \\ V /
 :  :::::::: | o ) o || |_ | _( o )) (
 '. '::::::' |__/|_n_||___||_| \_//_n_\
   '-.::''

Parameter Analysis and XSS Scanning tool based on golang
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
