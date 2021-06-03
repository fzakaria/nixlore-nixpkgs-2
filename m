From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.27 -> 0.3.30
Date: Thu, 03 Jun 2021 13:37:02 +0000
Message-ID: <125311.c853875196@nixpkgs.nixlore.dev>
In-Reply-To: <125311@nixpkgs.nixlore.dev>
References: <125311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125311#issuecomment-853875196
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing those out, I ended up just adding another custom option for the config data directory since we are patching that part of the build files already.
