From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocketchat-desktop: 3.7.8 -> 3.8.5
Date: Tue, 03 May 2022 12:02:12 +0000
Message-ID: <170883.c1116019773@nixpkgs.nixlore.dev>
In-Reply-To: <170883@nixpkgs.nixlore.dev>
References: <170883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170883#issuecomment-1116019773
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> meta.platforms is wrong. The download link is presumable only working on x86_64-linux and nothing else.

Thanks for pointing this out. I'll remember to change the target platform to x86_64-linux when I'll update package to the next version.
