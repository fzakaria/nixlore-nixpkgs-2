From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.9.6 -> 5.9.10
Date: Wed, 25 Nov 2020 02:01:16 +0000
Message-ID: <104373.c733413612@nixpkgs.nixlore.dev>
In-Reply-To: <104373@nixpkgs.nixlore.dev>
References: <104373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104373#issuecomment-733413612
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only used cachix for sharing binaries for the initial PR but I believe I just `nix-build -A linux_zen | cachix push`.

I'm not sure why you'd need cachix here though?

FYI 5.9.11 released
