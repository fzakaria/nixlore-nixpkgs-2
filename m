From: "MoritzFago" <MoritzFago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sanoid missing options
Date: Mon, 18 Sep 2023 20:22:26 +0000
Message-ID: <255966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255966
X-GitHub-Login: MoritzFago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[Sanoid supports to create snapshots more frequently than once per hour, or to defer pruning until the pool is fuller than a certain percentage](https://github.com/jimsalterjrs/sanoid/wiki/Sanoid#options). [NixOS is missing the options to configure this.](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=services.sanoid.templates.%3Cname%3E.)

### Expected behavior
Support to configure Sanoid fully.

### Notify maintainers
@lopsided98

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255966
