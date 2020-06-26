From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.hstspreload: 2020.5.19 -> 2020.6.9
Date: Fri, 26 Jun 2020 01:08:09 +0000
Message-ID: <91476.r437954542@nixpkgs.nixlore.dev>
In-Reply-To: <91476@nixpkgs.nixlore.dev>
References: <91476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91476#pullrequestreview-437954542
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/91476
3 packages failed to build:
google-music-scripts python37Packages.google-music python38Packages.google-music

4 packages built:
python37Packages.hstspreload python37Packages.httpx python38Packages.hstspreload python38Packages.httpx
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
