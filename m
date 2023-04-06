From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/home-assistant:_fix_infinite_recursion_wh?= =?utf-8?q?en_derivations_are_use=E2=80=A6?=
Date: Thu, 06 Apr 2023 14:04:49 +0000
Message-ID: <224908.c1499118452@nixpkgs.nixlore.dev>
In-Reply-To: <224908@nixpkgs.nixlore.dev>
References: <224908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224908#issuecomment-1499118452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your reason for not using a declarative config if you already use a derivation?

I am trying to set up ldap login which is written into a script. See https://www.home-assistant.io/docs/authentication/providers/#command-line for details.
