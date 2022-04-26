From: "mixedCase" <mixedCase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Tue, 26 Apr 2022 19:00:41 +0000
Message-ID: <137232.c1110145862@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-1110145862
X-GitHub-Login: mixedCase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try running brave in native wayland and tell if you have gpu acceleration? I am running it now native and everything is software rendered, unlike chromium

Same as you, I do not have gpu acceleration when selecting Wayland as my Ozone platform.

The original comment I posted is no longer valid however, I do not get a black screen anymore, but I am running kernel 5.17. I don't remember if that was a kernel (read: amdgpu) or a browser thing.
