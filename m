From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Security fixes
Date: Tue, 26 Jul 2022 20:11:43 +0000
Message-ID: <182834.c1195931045@nixpkgs.nixlore.dev>
In-Reply-To: <182834@nixpkgs.nixlore.dev>
References: <182834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182834#issuecomment-1195931045
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke cross, but already fixed upstream so on a new update it should be good again: https://github.com/vim/vim/pull/10777. Of course we do need to set that flag then, but that's fine.
