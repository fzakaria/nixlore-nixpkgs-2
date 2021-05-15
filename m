From: "timsofteng" <timsofteng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Swappy is broken
Date: Sat, 15 May 2021 19:17:47 +0000
Message-ID: <123153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123153
X-GitHub-Login: timsofteng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I got this error on unstable when I invoke swappy from my terminal:

** (swappy:5998): CRITICAL **: 22:14:39.564: original image not loaded

(swappy:5998): GLib-GObject-CRITICAL **: 22:14:39.564: g_object_unref: assertion 'G_IS_OBJECT (object)' failed

**To Reproduce**
Steps to reproduce the behavior:
1. Invoke "swappy" from terminal.

**Expected behavior**
I guess it should start work:)

**Screenshots**
![image](https://user-images.githubusercontent.com/51912173/118375579-26ddf100-b5cb-11eb-9e1c-8f79c8c81390.png)

**Notify maintainers**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123153
