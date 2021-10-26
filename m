From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: harden ProtectProc
Date: Tue, 26 Oct 2021 14:47:52 +0000
Message-ID: <122460.c952016817@nixpkgs.nixlore.dev>
In-Reply-To: <122460@nixpkgs.nixlore.dev>
References: <122460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122460#issuecomment-952016817
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, these tests take forever on darwin & aarch64. Is there any reason to believe that the hardening might be broken on these systems? I don't know how systemd behaves there.
