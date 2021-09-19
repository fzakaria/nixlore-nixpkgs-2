From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove @sdll from maintainers
Date: Sun, 19 Sep 2021 18:59:58 +0000
Message-ID: <138388.c922520357@nixpkgs.nixlore.dev>
In-Reply-To: <138388@nixpkgs.nixlore.dev>
References: <138388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138388#issuecomment-922520357
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i personally prefer having
```
maintainers = with maintainers; [ ];
```
instead of removing the whole line
