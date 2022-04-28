From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add missing vulkan-headers dependency
Date: Thu, 28 Apr 2022 22:42:05 +0000
Message-ID: <170789.c1112720285@nixpkgs.nixlore.dev>
In-Reply-To: <170789@nixpkgs.nixlore.dev>
References: <170789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170789#issuecomment-1112720285
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was failing for me on `nixos-unstable-small` (6766fb6503a) and this fixed it. It does build fine on master though.
