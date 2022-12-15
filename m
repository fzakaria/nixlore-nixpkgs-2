From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Thu, 15 Dec 2022 14:15:39 +0000
Message-ID: <187507.c1353161605@nixpkgs.nixlore.dev>
In-Reply-To: <187507@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#issuecomment-1353161605
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, it seems there is an issue when you don't use gamescope in the NixOS configure :thinking: 

```
error: The option `programs.steam.gamescopeSession' is used but not defined.
(use '--show-trace' to show detailed location information)
```
