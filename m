From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soundmodem
Date: Wed, 06 Jan 2021 09:36:29 +0000
Message-ID: <108545.c755191617@nixpkgs.nixlore.dev>
In-Reply-To: <108545@nixpkgs.nixlore.dev>
References: <108545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108545#issuecomment-755191617
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Ok, looks like I've managed to fix that but there's more errors popping up. I'm sorry, but I don't have time and the knowledge to fix a package that also has issues on the [ArchLinux AUR](https://aur.archlinux.org/packages/soundmodem) according to the last comment there from 2015. 
If you have the time and knowledge of C++, please fix it and I'll be happy to continue with the package. I won't close the issue for now, but I won't continue working on it until these issues are fixed.~~
Found a 0.20 version by looking at the PKGBUILD and it seems to build now. The binary runs but complains about a missing config file, so this will still need a module.
