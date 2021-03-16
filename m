From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 7.0.211 -> 7.2.3
Date: Tue, 16 Mar 2021 22:00:16 +0000
Message-ID: <115302.c800641110@nixpkgs.nixlore.dev>
In-Reply-To: <115302@nixpkgs.nixlore.dev>
References: <115302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115302#issuecomment-800641110
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! NoMachine unfortunately remove their old versions, which means that the derivation breaks every time they release a new version, so `nomachine-client` always needs a port to stable.
