From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] nixos/mosquitto: leverage systemd credentials
Date: Thu, 27 Jul 2023 00:11:58 +0000
Message-ID: <245559.c1652711987@nixpkgs.nixlore.dev>
In-Reply-To: <245559@nixpkgs.nixlore.dev>
References: <245559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245559#issuecomment-1652711987
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, missed the backport label in the pr. while this should in theory not break anything it also doesn't *fix* anything, or add features that are needed for something else. as such we'll not backport it until there's a demonstrable need.
