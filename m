From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-2-init: Change permission of /etc/nixos only if it exists
Date: Sat, 09 Sep 2023 04:02:38 +0000
Message-ID: <247153.c1712406379@nixpkgs.nixlore.dev>
In-Reply-To: <247153@nixpkgs.nixlore.dev>
References: <247153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247153#issuecomment-1712406379
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then it should check for a broken symlink
