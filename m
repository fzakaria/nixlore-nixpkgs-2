From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: Fix build for duplicates in locales list
Date: Wed, 22 Sep 2021 23:16:55 +0000
Message-ID: <138955.c925395780@nixpkgs.nixlore.dev>
In-Reply-To: <138955@nixpkgs.nixlore.dev>
References: <138955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138955#issuecomment-925395780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I need a set type for properly merging pipewire modules. Right now they are duped when you change a default one.
