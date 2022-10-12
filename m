From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Wed, 12 Oct 2022 14:21:47 +0000
Message-ID: <181819.c1276263702@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1276263702
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes The remaining problems on [my branch](https://github.com/SuperSamus/nixpkgs/tree/bottles) are that the interface is extremely slow, and that the `Core` section in `Preferences` doesn't open.
(Also, Vulkan in 32-bit bottles isn't tested with my workaround, read https://github.com/NixOS/nixpkgs/issues/182539#issuecomment-1270484695)
