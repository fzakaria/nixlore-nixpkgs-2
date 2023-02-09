From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310: 3.10.9 -> 3.10.10; python311: 3.11.1 -> 3.11.2
Date: Thu, 09 Feb 2023 02:52:51 +0000
Message-ID: <215401.c1423545538@nixpkgs.nixlore.dev>
In-Reply-To: <215401@nixpkgs.nixlore.dev>
References: <215401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215401#issuecomment-1423545538
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, building it on master went nowhere, due to libuv test flakiness, that was fixed in #211896, which is currently on staging-next.
