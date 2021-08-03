From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update URL of apple-sdk-11
Date: Tue, 03 Aug 2021 23:29:44 +0000
Message-ID: <125032.c892233235@nixpkgs.nixlore.dev>
In-Reply-To: <125032@nixpkgs.nixlore.dev>
References: <125032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125032#issuecomment-892233235
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the URL is dead, it's probably reasonable to backport this to 21.05, right?
Otherwise 21.05 will fail for people trying to compile things from scratch

Attempt to cherry-pick in: #132608
