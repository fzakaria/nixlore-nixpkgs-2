From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: init at 0.14.0
Date: Tue, 20 Oct 2020 05:38:40 +0000
Message-ID: <98479.c712604169@nixpkgs.nixlore.dev>
In-Reply-To: <98479@nixpkgs.nixlore.dev>
References: <98479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98479#issuecomment-712604169
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.11.1 has been released in the meantime, and releases have slowed down abit. It adds [very nice-to-have post-processing](https://blog.brixit.nl/pinephone-camera-pt4/#hdr-and-stacking). I can do the bump itself without the extra deps, but I'd like to package them first. Waiting for [halide: 2019.08.27 -> 10.0.0, enable on aarch64-linux](https://github.com/NixOS/nixpkgs/pull/100202) so I can open a PR for [HDR+](https://github.com/timothybrooks/hdr-plus).
