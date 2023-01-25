From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Wed, 25 Jan 2023 16:19:29 +0000
Message-ID: <167994.c1403873263@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1403873263
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmh, I `nixosTests.systemd-cryptenroll` still is marked as broken, times out and refers to this issue. I think we need to reopen.
