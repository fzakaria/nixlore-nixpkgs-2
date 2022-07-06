From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_19: init at 19.0.7
Date: Wed, 06 Jul 2022 07:24:06 +0000
Message-ID: <180269.c1175873743@nixpkgs.nixlore.dev>
In-Reply-To: <180269@nixpkgs.nixlore.dev>
References: <180269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180269#issuecomment-1175873743
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was i686 support dropped in electron 19?

Yeah, the build for `i686-linux` is not included for Electron 19. Reflected that in the latest commit
