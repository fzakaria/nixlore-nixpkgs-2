From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: disable module signing
Date: Sun, 27 Dec 2020 19:06:35 +0000
Message-ID: <107625.c751504604@nixpkgs.nixlore.dev>
In-Reply-To: <107625@nixpkgs.nixlore.dev>
References: <107625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107625#issuecomment-751504604
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenWRT doesn't disable module signatures but simply doesn't set the option. Pretty sure it defaults to yes.
