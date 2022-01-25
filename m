From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: 3.7.2 -> 3.7.3
Date: Tue, 25 Jan 2022 19:24:32 +0000
Message-ID: <156588.c1021529954@nixpkgs.nixlore.dev>
In-Reply-To: <156588@nixpkgs.nixlore.dev>
References: <156588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156588#issuecomment-1021529954
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's certainly not a purely-bugfix release.  There's KTLS support added, crypto allowlisting (causing issues on Fedora together with their aggressive policies), etc.
