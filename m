From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfs4: 0.0.12 -> 0.0.14-tor2
Date: Sat, 12 Nov 2022 07:30:24 +0000
Message-ID: <200749.c1312398450@nixpkgs.nixlore.dev>
In-Reply-To: <200749@nixpkgs.nixlore.dev>
References: <200749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200749#issuecomment-1312398450
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.0.14 fixes important obfuscation bugs. The Tor Anti-Censoship Team sent the following mail to Tor Bridge operators:

> Hello,
> 
> I'm contacting you as you operate a Tor Bridge. First thank you for running the
> bridge and helping others with it.
> 
> There is a new version of obfs4proxy (0.0.14) that fixes some important
> obfuscation bugs, the details of will be published soon. Please upgrade as soon
> as possible, to keep users safe.
> 
> If you use debian you can find the Debian package in stable-backports:
>   https://packages.debian.org/stable-backports/obfs4proxy
> 
> If you use docker you'll find the latest version in docker hub:
>   https://hub.docker.com/r/thetorproject/obfs4-bridge/
> 
> We are providing a package for ubuntu jammy:
>   https://people.torproject.org/~meskio/jammy/obfs4proxy_0.0.14-1_amd64.deb
> 
> Or you can find the source code in the upstream repository:
>   https://gitlab.com/yawning/obfs4
> 
> If you need help upgrading your relay, please use the tor-relays mailing list:
>   https://lists.torproject.org/cgi-bin/mailman/listinfo/tor-relays
> Or the Tor Forum:
>   https://forum.torproject.net/c/support/relay-operator/17
> 
> We appreciate a lot your effort and time!
> Thank you
> 
> The Tor Anti-Censoship Team
