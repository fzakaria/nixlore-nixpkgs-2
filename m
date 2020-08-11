From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.3 initrd.network.ssh Dropbear does not find SSH host key
Date: Tue, 11 Aug 2020 12:28:15 +0000
Message-ID: <95166.c671916261@nixpkgs.nixlore.dev>
In-Reply-To: <95166@nixpkgs.nixlore.dev>
References: <95166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95166#issuecomment-671916261
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  dropbear initrd ssh doesn't find host keys

can you tell what *exactly* happened? To set this up, you also need to configure a network interface in initrd and you usually have to wait a bit until the ssh server is up and running.
