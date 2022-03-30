From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Screen Autorotate not working after a recent upgrade
Date: Wed, 30 Mar 2022 16:43:32 +0000
Message-ID: <166438.c1083375121@nixpkgs.nixlore.dev>
In-Reply-To: <166438@nixpkgs.nixlore.dev>
References: <166438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166438#issuecomment-1083375121
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot from 2022-03-31 00-48-11](https://user-images.githubusercontent.com/2651231/160888661-0fd5e33c-3e54-444e-87d3-6f0ad8b48a2f.png)
> #165840 I am confused.

Yes, your previous patch does make it work, however after a recent upgrade, the above error appears and the screen no longer rotates automatically.

After reboot my laptop, I have some updates:
In the gnome extension setting dialog, it says the screen autorotate is incompatible to current version of gnome.

I guess bump the version the screen autorotate can solve this problem?
