From: "jbpratt" <jbpratt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation: implement kubevirt config
Date: Tue, 21 Dec 2021 11:55:09 +0000
Message-ID: <151482.c998718012@nixpkgs.nixlore.dev>
In-Reply-To: <151482@nixpkgs.nixlore.dev>
References: <151482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151482#issuecomment-998718012
X-GitHub-Login: jbpratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why don't you merge the 2 files into one in `modules/virtualisiation/kubevirt.nix` ? the nixos-generators PR can then just import that module and would be more minimal

Consolidated it down as suggested. Please let me know if this is what you intended.
