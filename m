From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wakeonwlan: init WoWLAN service
Date: Tue, 10 May 2022 23:13:51 +0000
Message-ID: <135063.c1123000676@nixpkgs.nixlore.dev>
In-Reply-To: <135063@nixpkgs.nixlore.dev>
References: <135063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135063#issuecomment-1123000676
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- does `networkd` have native support for `WoWLAN`?
- should we add this functionality behind the `networking.interfaces.<name>` option?
- should we support all the methods `iw` does?
