From: "oati" <oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sanic: enable since GHSA-7p79-6x2v-5h88 is resolved
Date: Sun, 03 Apr 2022 02:19:49 +0000
Message-ID: <166594.c1086762091@nixpkgs.nixlore.dev>
In-Reply-To: <166594@nixpkgs.nixlore.dev>
References: <166594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166594#issuecomment-1086762091
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Looking at that patch more closely,
> You should either use a supported version of Python (v3.6 - v3.9) or upgrade Sanic to v21+.

nixpkgs is on sanic version 21.12.1
