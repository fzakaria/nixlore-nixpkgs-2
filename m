From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 26 Jun 2023 12:13:43 +0000
Message-ID: <225513.c1607344026@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1607344026
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me at the moment even when wrapped gks fails due to some qt mismatch; however this error (as the one above) should only affect the window display, saving the plot should still be possible. Before the qt mismatch I think for me gks was working with and without the wrapper. @thomasjm I will also test out the 1.9 branch in the coming days.
