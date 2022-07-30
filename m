From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: Pass-through CLI args
Date: Sat, 30 Jul 2022 20:25:29 +0000
Message-ID: <162738.c1200288550@nixpkgs.nixlore.dev>
In-Reply-To: <162738@nixpkgs.nixlore.dev>
References: <162738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162738#issuecomment-1200288550
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras, @Shados, ping :)
The flags fix the issue, and also I've learned why repackaging is a good thing (noticed links to starsector files chilling in `.nix-profile`), so this MR is better I guess
