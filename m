From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission service fails to start inside a container
Date: Mon, 10 Feb 2025 02:56:33 +0000
Message-ID: <258793.c2646810162@nixpkgs.nixlore.dev>
In-Reply-To: <258793@nixpkgs.nixlore.dev>
References: <258793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258793#issuecomment-2646810162
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@telometto @leoperegrino what's the error,  you can experiment with tweaking the hardening settings, and changing the execStart to use strace.
