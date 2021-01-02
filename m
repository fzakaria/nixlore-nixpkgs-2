From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcap 2.27 -> 2.44: breaks security wrapper for cap_dac_override
Date: Sat, 02 Jan 2021 17:52:08 +0000
Message-ID: <108228.c753507891@nixpkgs.nixlore.dev>
In-Reply-To: <108228@nixpkgs.nixlore.dev>
References: <108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108228#issuecomment-753507891
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff between these versions is quite small https://gitlab.com/apparmor/apparmor/-/compare/v2.13.5...v2.13.6

I don't think that should be responsible.
