From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.0.20 -> 1.0.24
Date: Tue, 09 Nov 2021 19:27:12 +0000
Message-ID: <145233.r801735921@nixpkgs.nixlore.dev>
In-Reply-To: <145233@nixpkgs.nixlore.dev>
References: <145233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145233#pullrequestreview-801735921
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/145233#issuecomment-964465235)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-145233]$ ./results/btop/bin/btop -v
btop version: 1.0.24
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
