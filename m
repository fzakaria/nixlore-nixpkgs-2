From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Sun, 12 Jul 2020 18:58:06 +0000
Message-ID: <92997.c657261463@nixpkgs.nixlore.dev>
In-Reply-To: <92997@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#issuecomment-657261463
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cuda versions are currently subject to this bug: https://github.com/IntelRealSense/librealsense/issues/6573#issuecomment-643725732
I don't plan to apply the patch as another PR is proposing an update to 2.36
