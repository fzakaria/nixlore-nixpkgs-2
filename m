From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakoune plugins and update.py update
Date: Thu, 09 Jun 2022 08:09:48 +0000
Message-ID: <176964.c1150809305@nixpkgs.nixlore.dev>
In-Reply-To: <176964@nixpkgs.nixlore.dev>
References: <176964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176964#issuecomment-1150809305
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sry I forgot to update the kakoune updater (first time so far). I've checked out the ranch and ran the kakoune update script but it choked on missing `;`;  line 15 of generated.nix
