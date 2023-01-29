From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods: 0.4.7.0 -> 2022.12
Date: Sun, 29 Jan 2023 15:10:40 +0000
Message-ID: <198487.c1407689375@nixpkgs.nixlore.dev>
In-Reply-To: <198487@nixpkgs.nixlore.dev>
References: <198487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198487#issuecomment-1407689375
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repository browser seems to be working correctly now!

Unfortunately, I've tried downloading a few tracks from the repo, but loading any of them crashes the game with a variant of:

```
FileNotFoundException: Cannot locate resource load-spawner.mesh in resource group Rockton County 18 Lakeside-TerrnObjects. in ResourceGroupManager::openResource at /build/source/OgreMain/src/OgreResourceGroupManager.cpp (line 704)
```
