From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antsimulator: 3.1 -> 4.2
Date: Sun, 06 Mar 2022 18:43:27 +0000
Message-ID: <162690.c1060016976@nixpkgs.nixlore.dev>
In-Reply-To: <162690@nixpkgs.nixlore.dev>
References: <162690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162690#issuecomment-1060016976
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it can't load some resources, I've got close to a white screen when starting it.
```
➜ /nix/store/9fnwzj9fird6llpmwams0f7wdff62cnm-antsimulator-4.2/bin/antsimulator 
Configuration file couldn't be found.
Failed to load font "res/font.ttf" (failed to create the font face)
```
