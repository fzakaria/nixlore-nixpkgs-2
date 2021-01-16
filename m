From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config produces network configuration that times out when interface is removed
Date: Sat, 16 Jan 2021 04:45:36 +0000
Message-ID: <107908.c761398950@nixpkgs.nixlore.dev>
In-Reply-To: <107908@nixpkgs.nixlore.dev>
References: <107908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107908#issuecomment-761398950
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another situation is when a USB Wi-Fi Adapter is used, but the USB port is changed (this changes u index I believe).

I painfully confirmed that this is true.
