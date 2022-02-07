From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Mon, 07 Feb 2022 08:08:20 +0000
Message-ID: <158034.r874277194@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#pullrequestreview-874277194
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

almost all options are missing descriptions, those should definitely be added.

sorry for the barrage of comments on such a small module; most of them are minor nitpicks but some are substantial. we should endeavor to make module behaviour as unsurprising as possible, and currently this module can exhibit some quite surprising behavior.
