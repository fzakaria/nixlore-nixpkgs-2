From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.9.1 -> 1.9.2
Date: Sun, 07 Mar 2021 12:16:33 +0000
Message-ID: <113962.c792269386@nixpkgs.nixlore.dev>
In-Reply-To: <113962@nixpkgs.nixlore.dev>
References: <113962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113962#issuecomment-792269386
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the libgcrypt build. There is a musl patch that no longer applies. see https://github.com/NixOS/nixpkgs/pull/115327
