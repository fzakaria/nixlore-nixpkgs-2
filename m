From: "Raagh" <Raagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 28 Apr 2022 16:18:47 +0000
Message-ID: <161788.c1112403685@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1112403685
X-GitHub-Login: Raagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Definitely the right place! All of the selections by default will have some way of editing the configuration files. Even if I removed vim in general I'd make sure to add it to the No Desktop selection. But I think for now the best choice is to leave vim in all of the options. Do you think we should leave in wget, even if just for the No Desktop option?

That is good to hear, thanks.  Personally, I don't need wget on the first boot and as long as I have a way to edit the configuration files then I can add it myself (it is the first thing I would add to my package list though so it wouldn't hurt me to have it already)

Thanks for all the work you have been doing, I was eager to try nix for quite a long time but got scared of the process a few times. Since I found your images I had a lot of fun installing them and setting up my environment.
