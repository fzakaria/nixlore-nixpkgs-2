From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netclient: No support for DNS due to requiring modification of /etc/hosts
Date: Fri, 26 Jan 2024 11:49:37 +0000
Message-ID: <260817.c1911949765@nixpkgs.nixlore.dev>
In-Reply-To: <260817@nixpkgs.nixlore.dev>
References: <260817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260817#issuecomment-1911949765
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Current documentation](https://web.archive.org/web/20240126114843/https://docs.netmaker.io/architecture.html#coredns) suggests pointing your client machine to the CoreDNS' IP address. I have confirmed this with Netmaker developers on Discord.
