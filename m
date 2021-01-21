From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.mongoengine: 0.21.0 -> 0.22.0
Date: Thu, 21 Jan 2021 08:58:57 +0000
Message-ID: <106948.c764485641@nixpkgs.nixlore.dev>
In-Reply-To: <106948@nixpkgs.nixlore.dev>
References: <106948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106948#issuecomment-764485641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog
```
Changes in 0.22.0
Fix LazyReferenceField dereferencing in embedded documents #2426
Fix regarding the recent use of Cursor.__spec in .count() that was interfering with mongomock #2425
Drop support for Python 3.5 by introducing f-strings in the codebase
```
