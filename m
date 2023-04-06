From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elfutils: 0.188 -> 0.189 breaks cgo golang builds
Date: Thu, 06 Apr 2023 12:26:04 +0000
Message-ID: <222528.c1498980888@nixpkgs.nixlore.dev>
In-Reply-To: <222528@nixpkgs.nixlore.dev>
References: <222528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222528#issuecomment-1498980888
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, pulling in zstd with enabled static works for me, thank you for looking into this @trofi!
