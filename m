From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Mon, 25 Jul 2022 17:21:05 +0000
Message-ID: <182577.c1194379616@nixpkgs.nixlore.dev>
In-Reply-To: <182577@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#issuecomment-1194379616
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added a test to verify that a crashing service appears in coredumpctl.
