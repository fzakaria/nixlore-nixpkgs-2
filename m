From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nixos manual: nixos-rebuild switch to clear boot entries
Date: Thu, 28 Oct 2021 00:42:42 +0000
Message-ID: <143230.c953410797@nixpkgs.nixlore.dev>
In-Reply-To: <143230@nixpkgs.nixlore.dev>
References: <143230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143230#issuecomment-953410797
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild boot` is a little more appropriate for this because it doesn't imply a configuration change to the running system. both work fine however, maybe the docs should mention both?
