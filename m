From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts: force grep to treat dictionaries as text files
Date: Fri, 23 Oct 2020 04:12:59 +0000
Message-ID: <101194.r515263462@nixpkgs.nixlore.dev>
In-Reply-To: <101194@nixpkgs.nixlore.dev>
References: <101194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101194#pullrequestreview-515263462
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. Had to comment out `aspellDicts.en-science` in my home config, so hopefully this gets merged soon and makes it into a `nixos-unstable` bump!

```
[10 built, 161 copied (1868.3 MiB), 592.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/101194
4 packages built:
aspellDicts.en-computers aspellDicts.en-science paperwork retext
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
