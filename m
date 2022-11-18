From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro: glxinfo i686 failing with amdgpu-pro or also steam: glXChooseVisual failed again
Date: Fri, 18 Nov 2022 10:22:29 +0000
Message-ID: <201499.c1319807840@nixpkgs.nixlore.dev>
In-Reply-To: <201499@nixpkgs.nixlore.dev>
References: <201499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201499#issuecomment-1319807840
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, that seems to be unrelated.

You can fix steam by using `amdgpu` instead of `amdgpu-pro`. I thought I needed pro because of hip, but it seems to not be the case, witch is good.

Since the webgl rendering issue persists, it is also not related to this issue, sorry.
