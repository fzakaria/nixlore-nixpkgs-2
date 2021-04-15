From: "JonathanILevi" <JonathanILevi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DMD Marked Broken
Date: Thu, 15 Apr 2021 16:03:42 +0000
Message-ID: <119548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119548
X-GitHub-Login: JonathanILevi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @ThomasMader @lionello

DMD, on Master and Unstable, is marked as broken (88513c0) because hydra was failing to build it.  What is causing this issue? I just successfully built is on my rig.

The commit to update DMD to 2.095.1 (7e05c58) was done since it was marked as broken but not remove it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119548
