From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] R: multiple version support
Date: Tue, 21 Mar 2023 21:34:07 +0000
Message-ID: <222423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222423
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Initialize framework to support multiple versions of R. Follows a convention similar to what's done for Julia.

@jbedo @alexvorobiev

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222423
base-commit: d352699fa1751a910eeaecb3ebf23a8ab592ba50
