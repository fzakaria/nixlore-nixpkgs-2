From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mopidy-local: init at 3.1.1
Date: Sun, 18 Oct 2020 16:31:07 +0000
Message-ID: <93400.c711277089@nixpkgs.nixlore.dev>
In-Reply-To: <93400@nixpkgs.nixlore.dev>
References: <93400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93400#issuecomment-711277089
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/93400/commits/20b2e8eedca7d97dc9924693ee7c4a5fb83175fa

This commit should be split in two (local-images and local-sqlite) and use the format described in CONTRIBUTING.md, e.g.

```
mopidy-local-images: remove

The what and why here
```
