From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zulu: 11.52.13 -> 11.62.17 and 8.48.0.53 -> 8.68.0.19
Date: Tue, 24 Jan 2023 02:09:55 +0000
Message-ID: <212348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212348
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

There are a couple of vulnerabilities in the current version:
- https://nvd.nist.gov/vuln/detail/CVE-2022-34169
- https://nvd.nist.gov/vuln/detail/CVE-2021-35550

@alexvorobiev 

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212348
base-commit: 43f26f49b58fc208e730af649ed38d4d2159618f
