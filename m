From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steghide: init at 0.5.1
Date: Sat, 07 Jan 2023 20:11:13 +0000
Message-ID: <191212.c1374596574@nixpkgs.nixlore.dev>
In-Reply-To: <191212@nixpkgs.nixlore.dev>
References: <191212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191212#issuecomment-1374596574
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have discovered that [it had been pulled out of nixpkgs](https://discourse.nixos.org/t/removal-of-insecure-steghide-package/12071) before. The situation hasn't changed since. While only a part of the functionality is insecure and it may still be useful for some people, I think the [NUR repo](https://github.com/k3a/nurpkgs/tree/main/pkgs/steghide) is a better place for it instead of the main nixpkgs, so I am closing it.
