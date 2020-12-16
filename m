From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system instability after updating systems
Date: Wed, 16 Dec 2020 14:52:23 +0000
Message-ID: <106791.c746416422@nixpkgs.nixlore.dev>
In-Reply-To: <106791@nixpkgs.nixlore.dev>
References: <106791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106791#issuecomment-746416422
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable-small` has systemd 247 (which is how I first ran into this issue). I did switch to the `nixos-unstable` channel temporarily to rollback to systemd 246.6.
