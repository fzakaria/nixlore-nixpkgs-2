From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems/platforms: remove TI_CPTS override
Date: Sun, 21 Mar 2021 03:50:08 +0000
Message-ID: <113212.c803507469@nixpkgs.nixlore.dev>
In-Reply-To: <113212@nixpkgs.nixlore.dev>
References: <113212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113212#issuecomment-803507469
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'd like to get rid of old cruft, and there's no way removing the override can break anything with >=5.11 since the defconfig sets it.
