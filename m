From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1: Fix for pkgsMusl
Date: Sat, 23 May 2020 16:54:38 +0000
Message-ID: <88692.r417292753@nixpkgs.nixlore.dev>
In-Reply-To: <88692@nixpkgs.nixlore.dev>
References: <88692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88692#pullrequestreview-417292753
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Not sure if ofborg will be able to handle the stdenv bootstrap, but let's see.

@GrahamcOfBorg build pkgsMusl.libusb1

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
