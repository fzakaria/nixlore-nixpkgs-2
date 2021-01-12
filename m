From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcap 2.27 -> 2.44: breaks security wrapper for cap_dac_override
Date: Tue, 12 Jan 2021 09:37:31 +0000
Message-ID: <108228.c758531984@nixpkgs.nixlore.dev>
In-Reply-To: <108228@nixpkgs.nixlore.dev>
References: <108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108228#issuecomment-758531984
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The kernel.org bug tracker **is** used. It is just the case that there are no open bugs right now. Please file a bug there if you believe libcap has a bug. Please include an example sufficient to reproduce it.

Ok. Thanks. I think this is not a bug but rather an incompatibility regarding cap_to_text output that changed.
