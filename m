From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mimic (Mycroft's TTS engine)
Date: Tue, 14 Sep 2021 07:56:01 +0000
Message-ID: <137373.c918905755@nixpkgs.nixlore.dev>
In-Reply-To: <137373@nixpkgs.nixlore.dev>
References: <137373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137373#issuecomment-918905755
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mothsART I was able to reproduce your issue on Ubuntu 20.04. It seems this is [well-known issue with alsaPlugins](https://github.com/NixOS/nixpkgs/issues/6860). A few workarounds are mentioned in the linked issue.
