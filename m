From: "vivithecanine" <vivithecanine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Packaging Request] zramd
Date: Sun, 10 Oct 2021 18:46:47 +0000
Message-ID: <141203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141203
X-GitHub-Login: vivithecanine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Automatically setup swap on zram

- Significantly improves system responsiveness, especially when swap is under pressure.
- More secure, user data leaks into swap are on volatile media.
- Without swap-on-drive, there's better utilization of a limited resource: benefit of swap without the drive space consumption.
- Further reduces the time to out-of-memory kill, when workloads exceed limits.

**Metadata**

* homepage URL: https://github.com/maximumadmin/zramd
* source URL: https://github.com/maximumadmin/zramd
* license: MIT
* platforms: Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141203
