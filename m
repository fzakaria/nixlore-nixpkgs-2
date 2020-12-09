From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Wed, 09 Dec 2020 02:56:17 +0000
Message-ID: <105739.r547798272@nixpkgs.nixlore.dev>
In-Reply-To: <105739@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#pullrequestreview-547798272
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This module looks really good :+1: 

If anyone was interested a future PR could utilize the [upstream unit](https://github.com/hashicorp/nomad/blob/9a36ebe2289ceed706bc5dc97472c4e697a9df13/dist/systemd/nomad.service) via `systemd.packages`. Full bonus points would be awarded.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
