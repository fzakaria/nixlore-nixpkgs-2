From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: add libstdc++ and libgcc_s permissions to apparmor profile
Date: Fri, 05 Jun 2020 09:52:47 +0000
Message-ID: <89530.c639377888@nixpkgs.nixlore.dev>
In-Reply-To: <89530@nixpkgs.nixlore.dev>
References: <89530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89530#issuecomment-639377888
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, I wonder if it would be interesting to change at least the transmission test to have apparmor enabled, since IIRC this is the second time an update breaks because of missing apparmor profile updates for me.
