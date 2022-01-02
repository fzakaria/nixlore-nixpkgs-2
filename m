From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: harden ProtectProc
Date: Sun, 02 Jan 2022 14:56:50 +0000
Message-ID: <122460.c1003728245@nixpkgs.nixlore.dev>
In-Reply-To: <122460@nixpkgs.nixlore.dev>
References: <122460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122460#issuecomment-1003728245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, these tests take forever on darwin & aarch64. Is there any reason to believe that the hardening might be broken on these systems? I don't know how systemd behaves there.

There is no real systemd on darwin so nothing to worry about.
