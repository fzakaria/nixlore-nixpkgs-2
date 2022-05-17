From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 17 May 2022 16:37:16 +0000
Message-ID: <120479.c1129085355@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1129085355
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, i did some final cleanup... I applied all changes requested by @SuperSandro2000 and @dotlambda. I understand, that it is not a perfect solution to init at a low version in order to avoid more complicated bazel-packaging, but i think merging this can still be a valuable base to start from for future versions.
