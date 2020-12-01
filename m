From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Tue, 01 Dec 2020 16:51:00 +0000
Message-ID: <101071.c736677381@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#issuecomment-736677381
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added as a separate commit the updating of AppArmor to its latest major release: [3.0.0](https://gitlab.com/apparmor/apparmor/-/wikis/Release_Notes_3.0). Testers can cherry-pick only the other commit to stay on `2.13.5`.
