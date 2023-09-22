From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: set JDK for newer JetBrains Client versions
Date: Fri, 22 Sep 2023 04:16:17 +0000
Message-ID: <249699.c1730778267@nixpkgs.nixlore.dev>
In-Reply-To: <249699@nixpkgs.nixlore.dev>
References: <249699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249699#issuecomment-1730778267
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it better if we just remove the old environment variable as well? AFAIK there isn't any other IDEs that rely on it. Would have been nice is this change was made together with the corresponding client update so it's easier to keep track.

Also, I haven't been using Jetbrains products for a while so I can't test them (should probably remove myself as the maintainer of the gateway application as well).
