From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support building and installing docs in `buildDunePackage`
Date: Tue, 12 Jan 2021 18:28:32 +0000
Message-ID: <109136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109136
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably be controlled by a `buildDoc` switch or similar since not a lot of packages seem to support it.

* [ ] Add additional `doc` or `devdoc` output to `buildDunePackage` derivations
* [ ] Enable doc building

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109136
