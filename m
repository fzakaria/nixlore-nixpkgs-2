From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Bind mount for /etc/resolv.conf fails often
Date: Tue, 15 Jun 2021 17:08:55 +0000
Message-ID: <126234.c861676386@nixpkgs.nixlore.dev>
In-Reply-To: <126234@nixpkgs.nixlore.dev>
References: <126234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126234#issuecomment-861676386
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the direction.

After updating (new Steam runtime https://github.com/NixOS/nixpkgs/pull/126138/) and reinstalling Steam (it wouldn't launch anything with the new runtime) I can't reproduce the problem any more.

If the problem reappears I will report this upstream, otherwise I am going to close the issue in a few days.
