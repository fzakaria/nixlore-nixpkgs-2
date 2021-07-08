From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Thu, 08 Jul 2021 09:41:17 +0000
Message-ID: <121373.c876293264@nixpkgs.nixlore.dev>
In-Reply-To: <121373@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#issuecomment-876293264
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpotier the bug report right now isn't very detailled. You might want to rebuild with `enableDebugging`, and look at the coredump - or try bumping to the latest tag (v3.6-DEV2106) to see if it's an issue there.
