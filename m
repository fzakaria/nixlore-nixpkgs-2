From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: make kernel assertion lenient
Date: Wed, 21 Apr 2021 05:03:14 +0000
Message-ID: <119595.c823777968@nixpkgs.nixlore.dev>
In-Reply-To: <119595@nixpkgs.nixlore.dev>
References: <119595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119595#issuecomment-823777968
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may be good to make the assertion enabled by default when the kernel version is missing, with a separate override for disabling the check?

I guess it's the lesser of two evils 🙂 I don't mind either approach, so I'd be happy to adjust the implementation - let's just wait if anyone else has their two cents.
