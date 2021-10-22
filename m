From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piping-server-rust: init at 0.9.1
Date: Fri, 22 Oct 2021 17:40:37 +0000
Message-ID: <142591.r787117008@nixpkgs.nixlore.dev>
In-Reply-To: <142591@nixpkgs.nixlore.dev>
References: <142591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142591#pullrequestreview-787117008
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/142591#issuecomment-949836206)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-142591]$ ./results/piping-server-rust/bin/piping-server 
[2021-10-22T17:38:36Z INFO  piping_server] HTTP server is running on 8080...
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
