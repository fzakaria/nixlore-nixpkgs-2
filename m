From: "neighborhood999" <neighborhood999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting p10k theme for zsh not works
Date: Fri, 14 Jan 2022 03:06:04 +0000
Message-ID: <154696.c1012707880@nixpkgs.nixlore.dev>
In-Reply-To: <154696@nixpkgs.nixlore.dev>
References: <154696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154696#issuecomment-1012707880
X-GitHub-Login: neighborhood999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you doing this in home-manager ??

Yes, I'm using home-manager.

> you should really ask this in the home-manager repo or matrix, but this is what I have that works:

Yes, you're right, I'm sorry.

Thank you for your suggestion, I want to know did you add extra variables to change p10k theme? e.g `POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=("context" "dir")`, because I did this way before in my old laptop, but seems not works like above that I mentioned.

I applied @wahjava suggestion it works (change p10.zsh directly), just wonder know have any chance to change by `localVariables` haha.
