From: "juskrey" <juskrey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Resilio Sync 2.6+ have moved directory_root option from webui section to root
Date: Sun, 19 Jul 2020 05:29:23 +0000
Message-ID: <93460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93460
X-GitHub-Login: juskrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build ends up with error
```"Error while parsing config file: Invalid key context: 'directory_root' must be in global config section"```

https://github.com/NixOS/nixpkgs/blob/bb8f0cc2279934cc2274afb6d0941de30b6187ae/nixos/modules/services/networking/resilio.nix#L38

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93460
