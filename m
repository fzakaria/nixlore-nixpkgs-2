From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet doesn't unlock on SDDM
Date: Sat, 17 Aug 2024 07:35:34 +0000
Message-ID: <258296.c2294749343@nixpkgs.nixlore.dev>
In-Reply-To: <258296@nixpkgs.nixlore.dev>
References: <258296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258296#issuecomment-2294749343
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why but after adding both dedsm suggestions and the security.pam.services.kde subtree (I only had used login until now with the same setup) it worked? This has some black magic vibes lol, thanks!
