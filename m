From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joycond: init at unstable-2021-03-27
Date: Sun, 04 Apr 2021 16:14:29 +0000
Message-ID: <107099.c813058873@nixpkgs.nixlore.dev>
In-Reply-To: <107099@nixpkgs.nixlore.dev>
References: <107099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107099#issuecomment-813058873
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You also probably want to patch the `joycond.service` file since it hardcodes the path to the joycond executable.
> 
> I am already doing this though, see this:
> 
> https://github.com/NixOS/nixpkgs/blob/e47e2659400b69330123a080f876038f9e8a09e6/pkgs/os-specific/linux/joycond/default.nix#L26

You're right, I'm sorry, I must've missed this.
