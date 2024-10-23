From: "lifeashansen" <lifeashansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Doesn't complete setup when installed
Date: Wed, 23 Oct 2024 20:07:47 +0000
Message-ID: <250159.c2433337495@nixpkgs.nixlore.dev>
In-Reply-To: <250159@nixpkgs.nixlore.dev>
References: <250159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250159#issuecomment-2433337495
X-GitHub-Login: lifeashansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed this by installing vulkan-tools which has most dependencies of bottles then rebooted
