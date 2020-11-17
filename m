From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Tue, 17 Nov 2020 09:07:26 +0000
Message-ID: <96987.c728791523@nixpkgs.nixlore.dev>
In-Reply-To: <96987@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#issuecomment-728791523
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone has enough confidence about the NixOS test for freeswitch to confirm that the test failure is a problem with Python harness and everything inside the VM actually worked just fine? It looks like that…

It works on top of `nixos-unstable` so should be fine.
