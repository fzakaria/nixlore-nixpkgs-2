From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Sat, 24 May 2025 15:41:42 +0000
Message-ID: <259641.c2906897870@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2906897870
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I face an issue, Clicking on URL don't open default browser : I have
> 
> ```
> ~$ xdg-settings get default-web-browser
> librewolf.desktop
> ```
> 
> but when I click on a URL, written in an email in Thunderbird or in a message in Element, nothing happen.

Can you try running 'xdg-open' with a URL and share the output?
