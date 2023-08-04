From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux-firmware: 20230625 -> unstable-2023-07-24"
Date: Fri, 04 Aug 2023 20:04:27 +0000
Message-ID: <247184.c1666116254@nixpkgs.nixlore.dev>
In-Reply-To: <247184@nixpkgs.nixlore.dev>
References: <247184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247184#issuecomment-1666116254
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly what the fuck is even happening here. Literally none of those changes should break boot. Can you try bisecting the individual commits in linux-firmware? I'd really want to take whatever we find here upstream.
