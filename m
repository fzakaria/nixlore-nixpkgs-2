From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix alsa, pulseaudio (and jack, pipewire, steam) on x86_64
Date: Tue, 01 Feb 2022 14:15:10 +0000
Message-ID: <157631.c1026889124@nixpkgs.nixlore.dev>
In-Reply-To: <157631@nixpkgs.nixlore.dev>
References: <157631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157631#issuecomment-1026889124
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is quite unfortunate! I do wonder how other distros manage to do it without this patch.

@L-as I agree, and maybe there's a way to achieve this without a patch, but I was unable to determine what that is. Someone more knowledgeable than myself in this area might have more luck.

However, as described in https://github.com/NixOS/nixpkgs/pull/157352#issuecomment-1026440686, I think the first priority should be fixing what's broken. Then, if someone can find an alternative solution, that would be a great followup.
