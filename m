From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/plasma: 5.25.1 -> 5.25.2
Date: Mon, 04 Jul 2022 14:18:52 +0000
Message-ID: <179458.c1173875276@nixpkgs.nixlore.dev>
In-Reply-To: <179458@nixpkgs.nixlore.dev>
References: <179458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179458#issuecomment-1173875276
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I don't know what you mean. I can see `libsForQt5.polkit-kde-agent` and `libsForQt5.powerdevil` on the list of built packages, and my commit didn't touch broken flags, so anything that was built before, seems to build here as well, and anything which was marked as broken still is. Can you explain better please, or suggest how to fix the broken packages?
