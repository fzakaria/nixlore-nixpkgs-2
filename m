From: "floyza" <floyza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE audio control tray icon is gone when using pipewire
Date: Sat, 03 Apr 2021 05:18:30 +0000
Message-ID: <117966.c812813919@nixpkgs.nixlore.dev>
In-Reply-To: <117966@nixpkgs.nixlore.dev>
References: <117966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117966#issuecomment-812813919
X-GitHub-Login: floyza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the solution is just to have `kmix` and `plasma-pa` installed, so you can install them manually for now and that should work.
