From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Tue, 14 Mar 2023 22:33:13 +0000
Message-ID: <219778.c1468936429@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1468936429
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are still benefits to having the binary build around. It's a lot easier to hack on, and users (like myself) occasionally need to override things in order to upgrade/downgrade versions, play around with settings, etc. Luckily the maintenance burden of the binary build is much lower.

Right then maybe we should keep only the binary build?
