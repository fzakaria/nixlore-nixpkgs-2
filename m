From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: init
Date: Wed, 28 Dec 2022 09:20:00 +0000
Message-ID: <207106.c1366496647@nixpkgs.nixlore.dev>
In-Reply-To: <207106@nixpkgs.nixlore.dev>
References: <207106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207106#issuecomment-1366496647
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scrobbling was fixed by adding `/etc/resolv.conf` to the list of read-only binds.
