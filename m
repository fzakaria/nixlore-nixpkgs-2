From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Rstudio 2023.06.1+524
Date: Mon, 24 Jul 2023 23:51:10 +0000
Message-ID: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updating RStudio to latest release. WIP. To-do list:

- [ ] Fix yarn failure in panmirror that breaks the build. I am not familiar with node.js so any tips would be appreciated
- [ ] Enable Quarto and use dependency from nixpkgs

@alexvorobiev, @jbedo, @ciil, @cfhammill

nixpkgs-review log to follow...

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245269
base-commit: 916f31cd84c79b83ded53f491c846ee86c2341e8
