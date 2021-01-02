From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: init at unstable-2020-12-14
Date: Sat, 02 Jan 2021 03:37:43 +0000
Message-ID: <108164.c753425653@nixpkgs.nixlore.dev>
In-Reply-To: <108164@nixpkgs.nixlore.dev>
References: <108164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108164#issuecomment-753425653
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made SCTP support conditional on `stdenv.isLinux`.
