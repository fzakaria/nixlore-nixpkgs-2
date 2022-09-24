From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Sat, 24 Sep 2022 10:47:48 +0000
Message-ID: <192370.c1256937169@nixpkgs.nixlore.dev>
In-Reply-To: <192370@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#issuecomment-1256937169
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I tried it just now (but I'm on [8.9.6-30 Beta](https://github.com/NixOS/nixpkgs/pull/192751)) "New Item -> Document -> Uploaded large document and saved" and no crash occurred.

I've also updated the latest stable [here](https://github.com/NixOS/nixpkgs/pull/192750), so maybe you want to try to update to (depending on your channel) latest release and test it there again? I can't downgrade/switch channel without resetup of 1Password :/
