From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.gradio: 3.20.1 -> 3.43.1
Date: Fri, 08 Sep 2023 12:08:07 +0000
Message-ID: <254011.c1711568468@nixpkgs.nixlore.dev>
In-Reply-To: <254011@nixpkgs.nixlore.dev>
References: <254011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254011#issuecomment-1711568468
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now a cyclical dependency on gradio_client, which require some workarounds. About time I take a new look at this.
