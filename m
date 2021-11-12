From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel_4 fails to build on macOS Monterey
Date: Fri, 12 Nov 2021 06:55:41 +0000
Message-ID: <145590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145590
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Upstream bug: https://github.com/bazelbuild/bazel/issues/14216

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `bazel_4` on macOS Monterey

### Expected behavior
Successful build.

### Notify maintainers
@mboes 

### Metadata
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixpkgs-21.11pre329388.f096b7122ab, darwin"`
 - channels(uri): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145590
