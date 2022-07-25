From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower, power-profiles-daemon: Fix GI_TYPELIB_PATH for tests
Date: Mon, 25 Jul 2022 19:44:23 +0000
Message-ID: <182687.c1194541196@nixpkgs.nixlore.dev>
In-Reply-To: <182687@nixpkgs.nixlore.dev>
References: <182687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182687#issuecomment-1194541196
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'll send the fix to staging-next because I changed the logic of mesonEmulatorHook throw and if I add mesonEmulatorHook to it on master then when staging-next is merged there will be a throw
