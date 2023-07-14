From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland: fix IME for electron apps
Date: Fri, 14 Jul 2023 03:05:58 +0000
Message-ID: <239392.c1635199780@nixpkgs.nixlore.dev>
In-Reply-To: <239392@nixpkgs.nixlore.dev>
References: <239392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239392#issuecomment-1635199780
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that wayland IME protocol support is related with desktop environment, so maybe this may only work on plasma, and we need different workaround on other DEs.
