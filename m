From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2loopback: unstable-2020-04-22 -> unstable-2021-07-13, add bin output with utils
Date: Thu, 19 Aug 2021 13:52:02 +0000
Message-ID: <134311.c901933927@nixpkgs.nixlore.dev>
In-Reply-To: <134311@nixpkgs.nixlore.dev>
References: <134311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134311#issuecomment-901933927
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try putting `.out` on the end of it to choose the output explicitly. Very odd. When I in my REPL check the default output it gives me the kernel library. This seems more like a big with the NixOS module for the kernel.
