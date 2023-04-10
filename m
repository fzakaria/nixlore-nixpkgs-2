From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: LinVst
Date: Mon, 10 Apr 2023 01:59:09 +0000
Message-ID: <225533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225533
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LinVst adds support for Windows vst's to be used in Linux vst capable DAW's.

It allows a linux user to load Windows VST DLL files and run them nativly in a Linux DAW (Digital Audio Workstation).
Like Ardour

## Reason this is an important Package

I tried using pkgs.airwave on NixOS, but it failed to build as it requires manually downloading a non-free licensed zip file.
This package can be used instead to solve this problem.

* homepage URL: https://github.com/osxmidi/LinVst
* source URL: https://github.com/osxmidi/LinVst/archive/refs/tags/4.78.tar.gz
* license: gpl3
* platforms: unix, linux, wine
* Current Release URL: https://github.com/osxmidi/LinVst/releases/tag/4.78
* Wiki URL: https://github.com/osxmidi/LinVst/wiki

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225533
