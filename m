From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Sun, 22 May 2022 04:34:22 +0000
Message-ID: <169201.c1133816537@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1133816537
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to ```nixos-unstable-small``` seems to resolve this issue. gnome-online-accounts shows a google sign in page and epiphany is able to load web pages.
![image](https://user-images.githubusercontent.com/13490857/169678768-b99b0667-6672-4f68-96d7-dd6d888d5b20.png)
