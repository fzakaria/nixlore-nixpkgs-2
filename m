From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Fri, 21 Jan 2022 21:04:42 +0000
Message-ID: <156096.c1018858541@nixpkgs.nixlore.dev>
In-Reply-To: <156096@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#issuecomment-1018858541
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to target staging, and needs to be bumped to systemd/systemd-stable v250.3.

Furthermore, we should at least skim over the changes from v250..v250.3  and verify that they don't break any NixOS things.
