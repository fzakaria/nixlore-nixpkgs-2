From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build of pkgsCross.aarch64-multiplatform.openalSoft with pipewire fails
Date: Sat, 30 Jul 2022 13:17:25 +0000
Message-ID: <183774.c1200156366@nixpkgs.nixlore.dev>
In-Reply-To: <183774@nixpkgs.nixlore.dev>
References: <183774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183774#issuecomment-1200156366
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should create a issue upstream about using a better FindOSS.cmake

found these 2 which seem okay
https://github.com/gnuradio/gnuradio/blob/main/cmake/Modules/FindOSS.cmake
https://github.com/obsproject/obs-studio/blob/master/cmake/Modules/FindOSS.cmake
