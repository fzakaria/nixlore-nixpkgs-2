From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "wireshark: add wrapGAppsHook fixing open/save GUI"
Date: Wed, 23 Mar 2022 18:37:47 +0000
Message-ID: <147680.c1076688961@nixpkgs.nixlore.dev>
In-Reply-To: <147680@nixpkgs.nixlore.dev>
References: <147680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147680#issuecomment-1076688961
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this should have been reverted. I've been hit by broken file chooser on Ubuntu and made https://github.com/NixOS/nixpkgs/pull/165440 to fix it.
