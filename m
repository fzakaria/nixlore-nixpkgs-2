From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `timelimit` command-line execution time limit tool
Date: Tue, 05 Oct 2021 03:21:49 +0000
Message-ID: <140557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140557
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

timelimit executes a command and terminates the spawned process after a given time with a given signal. A “warning” signal is sent first, then, after a timeout, a “kill” signal, similar to the way init(8) operates on shutdown.

**Metadata**

* homepage URL: http://devel.ringlet.net/sysutils/timelimit/
* source URL: https://gitlab.com/timelimit/timelimit
* license: FreeBSD License (simplified 2-clause BSD)
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140557
