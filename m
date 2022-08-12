From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Fri, 12 Aug 2022 12:49:22 +0000
Message-ID: <182409.c1213076808@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1213076808
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the updater script is restoring the deps in the wrong way and only including the linux x64 ones, I'm working on fixing it

Edit: fixed.
