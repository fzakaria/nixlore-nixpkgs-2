From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Sat, 11 Jun 2022 11:06:33 +0000
Message-ID: <176828.c1152900194@nixpkgs.nixlore.dev>
In-Reply-To: <176828@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#issuecomment-1152900194
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the main reason for this feature is for devices that have an encrypted disk but allow for setting the passphrase later.
