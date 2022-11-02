From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `captive-browser` does not start
Date: Wed, 02 Nov 2022 19:43:57 +0000
Message-ID: <199200.c1301139704@nixpkgs.nixlore.dev>
In-Reply-To: <199200@nixpkgs.nixlore.dev>
References: <199200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199200#issuecomment-1301139704
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running the dhcpcd-specific commands in a shell coredumps with seccomp filter violations. pretty sure this is a bug in dhcpcd
