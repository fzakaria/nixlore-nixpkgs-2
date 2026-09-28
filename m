From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: Do not force ibus input method module on GTK
Date: Mon, 28 Sep 2026 11:34:42 +0000
Message-ID: <201815.c5869042200@nixpkgs.nixlore.dev>
In-Reply-To: <201815@nixpkgs.nixlore.dev>
References: <201815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201815#issuecomment-5869042200
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, successfully tested that GTK 3 and GTK 4 reports correct input method. Hopefully, other toolkits do not rely on GTK debug variables.
