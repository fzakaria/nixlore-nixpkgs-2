From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_3_compat, lua5_4_compat: set LUA_COMPAT_5_x as LUA_COMPAT_ALL was removed
Date: Sun, 26 Feb 2023 01:55:30 +0000
Message-ID: <218229.c1445245899@nixpkgs.nixlore.dev>
In-Reply-To: <218229@nixpkgs.nixlore.dev>
References: <218229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218229#issuecomment-1445245899
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduced rebuilds by changing compat flags based on version instead of always setting them all.
