From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: Fix shell scripting errors, runtime fixes
Date: Wed, 14 Jul 2021 03:10:48 +0000
Message-ID: <130062.c879550998@nixpkgs.nixlore.dev>
In-Reply-To: <130062@nixpkgs.nixlore.dev>
References: <130062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130062#issuecomment-879550998
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity what solution did you end up with ?

@happysalada I changed the module for now to not use `DynamicUser`.
