From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helvum build fails with multiple pkg-config's errors
Date: Tue, 30 Nov 2021 15:29:38 +0000
Message-ID: <148012.c982746013@nixpkgs.nixlore.dev>
In-Reply-To: <148012@nixpkgs.nixlore.dev>
References: <148012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148012#issuecomment-982746013
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, my fault, accidentially copy-pasted a segment from gtk3 to gtk4, but replaced only one mention of gtk3 with gtk4, ouch.

TL;DR: https://github.com/zseri/nixos-configs/commit/596b10009e897e194d3baed7ac3598dd866b00bd
