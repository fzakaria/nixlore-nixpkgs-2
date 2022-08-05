From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-facebook: fixes
Date: Fri, 05 Aug 2022 22:41:27 +0000
Message-ID: <185280.r1064213887@nixpkgs.nixlore.dev>
In-Reply-To: <185280@nixpkgs.nixlore.dev>
References: <185280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185280#pullrequestreview-1064213887
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These look good, thanks!

One thing, though, if you don't mind: can you edit the commit messages to follow [the manual](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-making-patches)?

For example:
```diff
- nixos.mautrix-facebook: Create group.
+ nixos/mautrix-facebook: create group
```
