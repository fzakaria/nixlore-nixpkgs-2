From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: erlang with debugging emulator
Date: Fri, 22 Sep 2023 11:30:59 +0000
Message-ID: <256671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256671
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

When using erlang, and especially when developing NIFs, it can be beneficial to have a version of erlang built with the [debugging emulator](https://www.erlang.org/doc/tutorial/debugging) enabled. It doesn't seem like nixpkgs includes a version of erlang (or makes it possible to override erlang) to include it. Details about how to build a debug enabled erlang runtime can be found [here](https://www.erlang.org/doc/installation_guide/install#Advanced-configuration-and-build-of-ErlangOTP_Building_How-to-Build-a-Debug-Enabled-Erlang-RunTime-System).

cc: @NixOS/beam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256671
