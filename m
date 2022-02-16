From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi: libs to enable wayland native
Date: Wed, 16 Feb 2022 21:30:19 +0000
Message-ID: <160234.c1042328469@nixpkgs.nixlore.dev>
In-Reply-To: <160234@nixpkgs.nixlore.dev>
References: <160234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160234#issuecomment-1042328469
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't make the libs optional as suggested in #126652, not sure if anyone has opinions there. IMO they should at least default to enabled so the cached build works with wayland.
