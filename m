From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.murmurhash: 1.0.5 -> 1.0.6
Date: Fri, 29 Oct 2021 16:57:59 +0000
Message-ID: <143483.r793268484@nixpkgs.nixlore.dev>
In-Reply-To: <143483@nixpkgs.nixlore.dev>
References: <143483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143483#pullrequestreview-793268484
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/143483

2 packages failed to build:
python38Packages.spacy-transformers python39Packages.spacy-transformers

10 packages built:
python38Packages.murmurhash python38Packages.preshed python38Packages.spacy python38Packages.textacy python38Packages.thinc python39Packages.murmurhash python39Packages.preshed python39Packages.spacy python39Packages.textacy python39Packages.thinc
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
