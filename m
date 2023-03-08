From: "rtesse" <rtesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootcint not available
Date: Wed, 08 Mar 2023 18:28:59 +0000
Message-ID: <220160.c1460660561@nixpkgs.nixlore.dev>
In-Reply-To: <220160@nixpkgs.nixlore.dev>
References: <220160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220160#issuecomment-1460660561
X-GitHub-Login: rtesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks for your answer. It is interesting, I am moving from homebrew to nix and rootcint is installed with brew (root version 6.29). I tested to install root from scratch and rootcint is also present in the install directory. 

If it is not a bug, I think we can close the issue, I will modify my script and use rootcling. 

Maybe could I suggest removing rootcint from the root package on nixos.search ? 

![image](https://user-images.githubusercontent.com/26649180/223802915-f3458f61-626b-41ed-98cc-b2db226fad2d.png)
