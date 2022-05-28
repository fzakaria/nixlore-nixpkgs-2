From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Sat, 28 May 2022 11:21:02 +0000
Message-ID: <174578.c1140241608@nixpkgs.nixlore.dev>
In-Reply-To: <174578@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#issuecomment-1140241608
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I do not think splitting is bad because yours is `libreoffice-bin` not really `libreoffice` by the common attribute naming nomenclature.

2. The very idea of imperative code in Nix inside Nixpkgs is not what people expect. This in itself is a valid criticism.
