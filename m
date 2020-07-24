From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Fri, 24 Jul 2020 21:09:58 +0000
Message-ID: <89453.c663735419@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-663735419
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the commit the `vend` package is using (https://github.com/nomad-software/vend/pull/10/commits/1c66266a7a9ab98897683bbc4f0a6dc26328a44a from https://github.com/nomad-software/vend/pull/10) fixes `aerc` and `mautrix-whatsapp` but breaks `hugo`.
