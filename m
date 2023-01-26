From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: allow customization of uefi_capsule.conf.
Date: Thu, 26 Jan 2023 23:56:48 +0000
Message-ID: <208326.c1405829648@nixpkgs.nixlore.dev>
In-Reply-To: <208326@nixpkgs.nixlore.dev>
References: <208326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208326#issuecomment-1405829648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this option has been moved away and having it in this file will make fwupd fail. Will be fixed in https://github.com/NixOS/nixpkgs/pull/212860
