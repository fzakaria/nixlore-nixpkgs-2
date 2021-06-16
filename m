From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Home-assistant: attribute 'hass-frontend' missing
Date: Wed, 16 Jun 2021 05:04:26 +0000
Message-ID: <127039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127039
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
hydra test are failing
https://hydra.nixos.org/build/145465049
Looking at the [logs](https://hydra.nixos.org/build/145465049/nixlog/1)
it looks like it's coming from this [PR](https://github.com/NixOS/nixpkgs/pull/126895)
(those are the only commits that were done on home-assistant)
cc @dotlambda @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127039
