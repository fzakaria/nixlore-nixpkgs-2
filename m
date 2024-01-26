From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netclient: No support for DNS due to requiring modification of /etc/hosts
Date: Fri, 26 Jan 2024 11:33:45 +0000
Message-ID: <260817.c1911932200@nixpkgs.nixlore.dev>
In-Reply-To: <260817@nixpkgs.nixlore.dev>
References: <260817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260817#issuecomment-1911932200
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure this can be closed now that Netmaker abandoned the idea of using hosts file: https://github.com/gravitl/netclient/pull/655

I'm just not sure what should be configured instead.
