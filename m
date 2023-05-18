From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Attic
Date: Thu, 18 May 2023 00:57:31 +0000
Message-ID: <232532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232532
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

>Attic is a self-hostable Nix Binary Cache server backed by an S3-compatible storage provider. It has support for global deduplication and garbage collection.

**Metadata**

* homepage URL: https://docs.attic.rs/
* source URL: https://github.com/zhaofengli/attic
* license: Apache License, Version 2.0
* platforms: linux, darwin

**Note**

Attic's author, @zhaofengli, has stated [here](https://discourse.nixos.org/t/introducing-attic-a-self-hostable-nix-binary-cache-server/24343/5):
> I will submit it [to nixpkgs] when the client APIs are stabilized. The attic client is designed to work with multiple servers (similar to git remotes), and it would suck to have to carry support for some early APIs because of old clients/servers shipped in nixpkgs. That’s why I would love to have people try it out now and point out issues :slight_smile:

I have created this issue for visibility and/or for people who want something to subscribe to so they can be informed when attic lands in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232532
