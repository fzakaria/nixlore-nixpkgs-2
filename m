From: "daemonspudguy" <daemonspudguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonup-qt: switch to source build
Date: Sat, 20 May 2023 21:01:46 +0000
Message-ID: <232065.c1556003235@nixpkgs.nixlore.dev>
In-Reply-To: <232065@nixpkgs.nixlore.dev>
References: <232065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232065#issuecomment-1556003235
X-GitHub-Login: daemonspudguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's clear that the PySide6 package available on nixpkgs isn't useable for ProtonUp-Qt. I would recommend changing this PR to use the AppImage.
