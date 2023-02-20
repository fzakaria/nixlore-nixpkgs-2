From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Mon, 20 Feb 2023 21:22:14 +0000
Message-ID: <214383.c1437562236@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1437562236
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, this now successfully fixes the new `nixosTests.systemd-credentials-tpm2` for 22.11, PTAL.
