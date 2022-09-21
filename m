From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please package Shutter Encoder
Date: Wed, 21 Sep 2022 03:59:03 +0000
Message-ID: <192179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192179
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> A converter designed by video editors.
> The professional compression tool accessible to all.

It's the best GUI video encoder for linux i found. Right now we don't have a GUI video encoder packaged that supports ProRes.

It could be better with a native GUI (like GTK4) and not written in Java. [Ciano](https://robertsanseries.github.io/ciano/index.html) looks nice, but does not support ProRes ([yet](https://github.com/robertsanseries/ciano/issues/135)).

I tested the AppImage and it is exactly what i need. ffmpeg has too much mental load for a task that should be easy.

**Metadata**

* homepage URL: https://www.shutterencoder.com/
* source URL: https://github.com/paulpacifico/shutter-encoder
* license: gpl3+
* platforms: windows, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192179
