From: "Algram" <Algram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MESA-LOADER: failed to open $driver
Date: Thu, 13 Aug 2020 12:48:53 +0000
Message-ID: <94315.c673457950@nixpkgs.nixlore.dev>
In-Reply-To: <94315@nixpkgs.nixlore.dev>
References: <94315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-673457950
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Thats what I am doing (At least I think so). I am using no overlays, flakes, pinning etc. This is the opengl config:

![image](https://user-images.githubusercontent.com/5053729/90136128-fb945000-dd73-11ea-97e2-6a8e01fec96e.png)

This is the sway config (using the home manager module, but with the package from nixpkgs):
![image](https://user-images.githubusercontent.com/5053729/90136168-0a7b0280-dd74-11ea-81aa-ae7e69f8afad.png)

And this is the channel I am using:
![image](https://user-images.githubusercontent.com/5053729/90136212-1a92e200-dd74-11ea-8d5d-a35a24c1938d.png)
