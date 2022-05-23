From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 23 May 2022 20:48:44 +0000
Message-ID: <120479.c1135124260@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1135124260
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @JohnAZoidberg (`manim` maintainer) and @hrhino (who fixed the package last time it broke): Do you still use `manimlib`? Upstream is now developing `manimgl`, as @naveen521kk explained above. Would you be OK with removing `manimlib` in favor of `ManimCommunity`, and perhaps adding `manimgl` in the future?
