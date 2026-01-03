From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: black screen after resume from suspend
Date: Sat, 03 Jan 2026 19:43:21 +0000
Message-ID: <170429.c3707306835@nixpkgs.nixlore.dev>
In-Reply-To: <170429@nixpkgs.nixlore.dev>
References: <170429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170429#issuecomment-3707306835
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is fixed in kernel 6.16: https://gitlab.freedesktop.org/drm/amd/-/issues/3208#note_3007407

But there could be more bugs that cause a similar issue.

I have given up on AMD. I use an Nvidia GPU now. Ironically, i have similar issues.
