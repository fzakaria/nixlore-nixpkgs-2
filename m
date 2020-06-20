From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpg-error: Fix cross build
Date: Sat, 20 Jun 2020 08:16:05 +0000
Message-ID: <91139.c646961799@nixpkgs.nixlore.dev>
In-Reply-To: <91139@nixpkgs.nixlore.dev>
References: <91139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91139#issuecomment-646961799
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed I can now successfully cross-compile libgpg-error, (and by this, most of cross NixOS). Also verified this is not a mass-rebuild on non-cross.

@Ericson2314, I assume you have tooling, or will file a followup PR for staging?
