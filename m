From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods: 0.4.7.0 -> 2022.12
Date: Wed, 28 Dec 2022 20:08:44 +0000
Message-ID: <198487.c1366890642@nixpkgs.nixlore.dev>
In-Reply-To: <198487@nixpkgs.nixlore.dev>
References: <198487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198487#issuecomment-1366890642
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it's the same error with @rapenne-s. Does it occur on every launch?

Interesting. It worked on the 2nd attempt. :fireworks: 

Repository browser is still troublesome though:
```
FileNotFoundException: Cannot locate resource arrow_rotate_anticlockwise.png in resource group FlagsRG. in ResourceGroupManager::openResource at /build/source/OgreMain/src/OgreResourceGroupManager.cpp (line 704)


FATAL ERROR: An internal error occured in Rigs of Rods.

Technical details below:

FileNotFoundException: Cannot locate resource arrow_rotate_anticlockwise.png in resource group FlagsRG. in ResourceGroupManager::openResource at /build/source/OgreMain/src/OgreResourceGroupManager.cpp (line 704)
```
