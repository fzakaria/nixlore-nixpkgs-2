From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox-syncserver: enable recommendedProxySettings
Date: Sun, 05 Feb 2023 22:36:07 +0000
Message-ID: <214826.c1418283835@nixpkgs.nixlore.dev>
In-Reply-To: <214826@nixpkgs.nixlore.dev>
References: <214826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214826#issuecomment-1418283835
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if anything we should indeed enable `recommendedProxySettings`, not just parts of it. kind of wondering why other existing setups worked fine without (we know of at least ours, and probably a couple others). did you get any errors?

that aside, this looks fine. tested on our system and haven't seen problems (yet).
