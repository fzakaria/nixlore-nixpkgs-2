From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-kcm doesn't install themes in the right folder
Date: Tue, 29 Sep 2020 06:03:43 +0000
Message-ID: <98997.c700469296@nixpkgs.nixlore.dev>
In-Reply-To: <98997@nixpkgs.nixlore.dev>
References: <98997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98997#issuecomment-700469296
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just read the post!
I'm don't know how a nixos package file is structured or how it works so I have a few questions tho

Where should I place this file?
I guess where the configuration.nix file is but I want to be sure I didn't misunderstand

How should it be linked to the configuration.nix file?
My guess here is to just link it like the hardware.nix file but if asking can avoid me a headhache I'm happy xD

Btw, thank you for your answer, it's really helpful. I'm pretty sure a lot of newcomers are confused by some of nixos quirks that makes it in particular instances more complicated than other distros, so thanks for the help

I would add to the first main take-away that just a deletion of a functionality might confuse people. Maybe adding a note to the package itself would be a good idea

Should I leave this issue opened for the main take-aways?
