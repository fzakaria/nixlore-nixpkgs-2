From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/security/rngd: Disable by default
Date: Sun, 23 Aug 2020 16:49:06 +0000
Message-ID: <96092.c678797274@nixpkgs.nixlore.dev>
In-Reply-To: <96092@nixpkgs.nixlore.dev>
References: <96092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96092#issuecomment-678797274
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, why did you remove the udev rules?

I removed the udev rules because they were all for hardware that's already handled by the kernel directly.
