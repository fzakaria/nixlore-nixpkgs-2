From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Sat, 16 Jan 2021 00:39:05 +0000
Message-ID: <109461.c761274887@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761274887
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doing adequate code reviews is difficult because there are often many hidden intrapersonal assumptions behind a simple PR in a tab on Github, like here.

In general I find this be untrue, most package ecosystems follow pretty set standard around their toolchains. Python, go, rust, autotools, meson, and cmake builds are usually similar to other builds using the same toolchain. So, you can still have people review and improve your PR in some aspects, without having to know the entirety of a package's context.
