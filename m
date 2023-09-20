From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm: init at unstable-2023-08-08
Date: Wed, 20 Sep 2023 07:22:02 +0000
Message-ID: <255808.c1727116154@nixpkgs.nixlore.dev>
In-Reply-To: <255808@nixpkgs.nixlore.dev>
References: <255808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255808#issuecomment-1727116154
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bloody hell, after a debacle with rebasing to squash and accidentally picking commits.

This is a great idea, I don't know why I didn't think to do that

> Instead of downloading all of them, I think it would be nice if you could specify the theme like you can in these other catppuccin SDDM PRs: https://github.com/NixOS/nixpkgs/pull/234800 https://github.com/NixOS/nixpkgs/pull/240990


The flavor selection option has been implemented, I've also updated the long description with the changes.

Also fixed the typo you pointed out and removed unstable from the pname

I'm ngl, I never actually checked if there were existing PRs for this. That's my bad, but I think this one has taken good things from the other two, and also the theme config from [sent's PR for the Chili SDDM theme](https://github.com/NixOS/nixpkgs/pull/224352) was the something that i beleive was missing from the other two catppuccin-sddm PRs
