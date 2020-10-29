From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 0.116.4 -> 0.117.0 (+ additional package updates)
Date: Thu, 29 Oct 2020 16:11:47 +0000
Message-ID: <101968.c718858982@nixpkgs.nixlore.dev>
In-Reply-To: <101968@nixpkgs.nixlore.dev>
References: <101968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101968#issuecomment-718858982
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

everything else passes:

```
https://github.com/NixOS/nixpkgs/pull/101968
4 packages failed to build:
datasette python37Packages.asgi-csrf python37Packages.datasette python38Packages.asgi-csrf

11 packages built:
google-music-scripts home-assistant python27Packages.spotipy python37Packages.google-music python37Packages.httpcore python37Packages.httpx python37Packages.spotipy python38Packages.google-music python38Packages.httpcore python38Packages.httpx python38Packages.spotipy
```
