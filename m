From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower, power-profiles-daemon: Fix GI_TYPELIB_PATH for tests
Date: Mon, 25 Jul 2022 19:24:38 +0000
Message-ID: <182687.c1194517909@nixpkgs.nixlore.dev>
In-Reply-To: <182687@nixpkgs.nixlore.dev>
References: <182687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182687#issuecomment-1194517909
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proper fix is to use  `mesonEmulatorHook`
