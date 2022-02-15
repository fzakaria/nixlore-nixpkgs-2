From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: 27.0.1 -> 27.2.0
Date: Tue, 15 Feb 2022 08:56:03 +0000
Message-ID: <152697.c1040017027@nixpkgs.nixlore.dev>
In-Reply-To: <152697@nixpkgs.nixlore.dev>
References: <152697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152697#issuecomment-1040017027
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

obs-studio-plugins.obs-websocket breaks with the current OBS release. Will look into that later. Given that their 5.0-alpha has no know working clients according to their [README](https://github.com/obsproject/obs-websocket#client-software), I'm very tempted to mark it broken until they have a working version.
