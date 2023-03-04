From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Sat, 04 Mar 2023 04:50:04 +0000
Message-ID: <205299.c1454426952@nixpkgs.nixlore.dev>
In-Reply-To: <205299@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#issuecomment-1454426952
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the missing lib problem is caused by https://github.com/NixOS/nixpkgs/pull/206643. When https://github.com/NixOS/nixpkgs/pull/219391 lands I'll try with enableJavaFX.
