From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.cc-by-nd-30: Specify redistributable = true
Date: Sun, 04 Dec 2022 17:02:11 +0000
Message-ID: <203109.c1336467673@nixpkgs.nixlore.dev>
In-Reply-To: <203109@nixpkgs.nixlore.dev>
References: <203109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203109#issuecomment-1336467673
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding ND. If you are picky, even running \"patchelf\" on the binary might violate this.

As the Creative Commons licenses, aside from CC0, are not suitable for software licensing, they are usually used to license data such as fonts and themes. Such target usually won't be `patchelf`-ed.
