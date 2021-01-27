From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wasabi: 0.8.0 -> 0.8.1
Date: Wed, 27 Jan 2021 06:32:05 +0000
Message-ID: <110869.r577019521@nixpkgs.nixlore.dev>
In-Reply-To: <110869@nixpkgs.nixlore.dev>
References: <110869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110869#pullrequestreview-577019521
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/110869

3 packages failed to build:
python37Packages.textacy python38Packages.textacy python39Packages.textacy

9 packages built:
python37Packages.spacy python37Packages.thinc python37Packages.wasabi python38Packages.spacy python38Packages.thinc python38Packages.wasabi python39Packages.spacy python39Packages.thinc python39Packages.wasabi
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
