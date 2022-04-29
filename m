From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord renders a black window on Wayland
Date: Fri, 29 Apr 2022 18:40:51 +0000
Message-ID: <159267.c1113610304@nixpkgs.nixlore.dev>
In-Reply-To: <159267@nixpkgs.nixlore.dev>
References: <159267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159267#issuecomment-1113610304
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @Baughn , where do you write this work around? My discord is black screen as well and passing `--use-gl=desktop` in the terminal works. However, I don't want to have to do that every time. I am relatively new to Linux, I feel like there is no `environment.systemPackages` file. So I'm lost exactly where to put this work around! Thanks!
> 
> Edit: Built an executable file to just do it for me. Though still curious where you are talking about.

My comment was only relevant on NixOS, where it’s part of the system configuration file. 

You sound like you’re just using Nix. In that case, home-manager does something similar.
