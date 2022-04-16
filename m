From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add .envrc
Date: Sat, 16 Apr 2022 05:01:37 +0000
Message-ID: <162462.c1100571767@nixpkgs.nixlore.dev>
In-Reply-To: <162462@nixpkgs.nixlore.dev>
References: <162462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162462#issuecomment-1100571767
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is already solvable with non-committed ignore rules in `.git/info/exclude` or user-level ignore rules.

There's nothing to do here and an actual envrc would be better to put in a new PR.
