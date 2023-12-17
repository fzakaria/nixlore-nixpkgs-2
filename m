From: "shadeyg56" <shadeyg56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Sun, 17 Dec 2023 23:13:09 +0000
Message-ID: <258684.c1859317967@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#issuecomment-1859317967
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my absence. I have been quite busy with uni finals and whatnot and just got around to this.

Bumped to version 2.1.0 and fixed the patches to work with it. 

@drupol I passed each dependency from pkgs, but didn't understand your second comment about the patch. All I did was move it up. I can't remember why I originally did that but I think it might be because of the order the patches needed to be applied in. I don't know, I'm not great at all the patch stuff haha.
