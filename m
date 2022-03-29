From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: option description mentions mautrix-telegram instead of mautrix-facebook
Date: Tue, 29 Mar 2022 20:25:56 +0000
Message-ID: <166312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166312
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When copying this to make a mautrix-twitter module, I realised that this line mentions mautrix-telegram instead of mautrix-facebook..

https://github.com/NixOS/nixpkgs/blob/ce8cbe3c01fd8ee2de526ccd84bbf9b82397a510/nixos/modules/services/misc/mautrix-facebook.nix#L95

Also since all these bridges use basically/exactly? the same module anyways, maybe they could be combined somehow?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166312
