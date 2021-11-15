From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn-standalone: fix installPhase on darwin
Date: Mon, 15 Nov 2021 21:36:03 +0000
Message-ID: <146185.c969344059@nixpkgs.nixlore.dev>
In-Reply-To: <146185@nixpkgs.nixlore.dev>
References: <146185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146185#issuecomment-969344059
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was extremely tempted to change the version string too to the standard unstable-xxxx-xx-xx but I'm sure it's weird for some reason. Problem is it includes characters that require escapes which is nasty.

Same, but I think @AndersonTorres would insist on it (authored <https://github.com/NixOS/rfcs/pull/107> after all). I figured there's no real use in arguing about it.
