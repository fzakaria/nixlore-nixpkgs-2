From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prusa-Slicer Printables.com integration is broken
Date: Fri, 29 Nov 2024 21:19:36 +0000
Message-ID: <246261.c2508672496@nixpkgs.nixlore.dev>
In-Reply-To: <246261@nixpkgs.nixlore.dev>
References: <246261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246261#issuecomment-2508672496
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be curl related: https://github.com/flathub/com.prusa3d.PrusaSlicer/pull/101#issuecomment-2504804611

So we'd need to get Prusa slicer linked to curl 7
