From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glitter: 1.5.0 -> 1.5.1
Date: Fri, 12 Nov 2021 21:19:39 +0000
Message-ID: <145682.r805235144@nixpkgs.nixlore.dev>
In-Reply-To: <145682@nixpkgs.nixlore.dev>
References: <145682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145682#pullrequestreview-805235144
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/145682#issuecomment-967575510)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-145682]$ ./results/glitter/bin/glitter 
error: The following required arguments were not provided:
    <action>
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
