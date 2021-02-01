From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsixel: mark as insecure
Date: Mon, 01 Feb 2021 15:45:00 +0000
Message-ID: <111579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111579
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
closes https://github.com/NixOS/nixpkgs/issues/90869 and closes https://github.com/NixOS/nixpkgs/issues/106204
Upstream has not replied to the issues https://github.com/saitoha/libsixel/issues/134 and https://github.com/saitoha/libsixel/issues/136.
```
8 packages removed:
ffmpeg-sixel-nightly (†2.3.x) green-pdfviewer-nightly (†2014-04-22) libsixel (†1.8.6) SDL_sixel (†1.2-nightly) termplay (†2.0.6) vp (†1.8) xsw (†0.1.2) zgv (†5.9)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111579
base-commit: 65211f5afcc3637c55423b327157a5eae05dff67
