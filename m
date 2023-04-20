From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: isl_0_20
Date: Thu, 20 Apr 2023 13:30:05 +0000
Message-ID: <226578.c1516334050@nixpkgs.nixlore.dev>
In-Reply-To: <226578@nixpkgs.nixlore.dev>
References: <226578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226578#issuecomment-1516334050
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding `autoreconfHook` to nativeBuildInputs
