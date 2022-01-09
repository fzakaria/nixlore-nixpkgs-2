From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shunit2: 2019-08-10 (unstable) -> 2.1.8 and use resholvePackage
Date: Sun, 09 Jan 2022 18:04:47 +0000
Message-ID: <154169.c1008346564@nixpkgs.nixlore.dev>
In-Reply-To: <154169@nixpkgs.nixlore.dev>
References: <154169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154169#issuecomment-1008346564
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir Curious what you think about this. 

I have PRs ready to convert a few Shell packages to use `resholvePackage`, but I'm a little unsure about the etiquette of converting packages other people maintain to use an API they may not be familiar with yet. 

I've noticed that you've used resholve in your dotfiles, so I'm hoping one of your packages is a good place to start.
