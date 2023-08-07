From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: add update script
Date: Mon, 07 Aug 2023 20:55:54 +0000
Message-ID: <247573.c1668566487@nixpkgs.nixlore.dev>
In-Reply-To: <247573@nixpkgs.nixlore.dev>
References: <247573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247573#issuecomment-1668566487
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know about https://github.com/Mic92/nix-update ? That seems to cover almost all of what you are doing here. You seem to be introducing a lot of complexity for an event that happens very infrequently.
