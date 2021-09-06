From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 06 Sep 2021 18:04:09 +0000
Message-ID: <136101.c913795094@nixpkgs.nixlore.dev>
In-Reply-To: <136101@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#issuecomment-913795094
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rechecked everything yet once again. Unsetting both `SDL_VIDEODRIVER` and  `XMODIFIERS` fixes the issue with Wayland for me. Does it, boppyt?
