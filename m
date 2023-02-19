From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libX11 1.8.3 breaks video rendering in some games, please patch/upgrade
Date: Sun, 19 Feb 2023 22:18:35 +0000
Message-ID: <217237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217237
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Here's the upstream bug in libX11 (https://gitlab.freedesktop.org/xorg/lib/libx11/-/issues/174) which includes a link to a merged patch (https://gitlab.freedesktop.org/xorg/lib/libx11/-/merge_requests/180.patch).

This is a request to either patch or upgrade libX11 in nixpkgs.

### Notify maintainers

@trofi was the last person to upgrade xorg.libX11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217237
