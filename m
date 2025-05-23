From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Fri, 23 May 2025 23:21:23 +0000
Message-ID: <259641.c2906009272@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2906009272
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I face an issue, Clicking on URL don't open default browser : 
I have
```
~$ xdg-settings get default-web-browser
librewolf.desktop
```
but when I click on a URL, written in an email in Thunderbird or in a message in Element, nothing happen.

I had a similar issue a year ago using Lily's flake : https://github.com/lilyinstarlight/nixos-cosmic/issues/273
I tried the trick given at that time and after a reboot, it does work.

I don't know what she did but this trick wasn't necessary anymore using Lily's flake?
