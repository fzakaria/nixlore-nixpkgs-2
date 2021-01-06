From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Wed, 06 Jan 2021 07:01:44 +0000
Message-ID: <108063.c755124169@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-755124169
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As this would be a critical part of nixpkgs/NixOS it might make sense to move it over to the nix-community or NixOS org later.

Sounds fine. I extracted it when I realized it might be generally useful for other projects. I'm experimenting with using it for my personal website. 

It may make sense to vendor it into nixpkgs like we do with highlight.js so people can build the manual offline more reliably. I'm assuming that's why we vendor it that way.
