From: "henriqueqc" <henriqueqc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cntlm: does not work properly compared to Ubuntu
Date: Wed, 04 Dec 2024 12:36:21 +0000
Message-ID: <146097.c2517231337@nixpkgs.nixlore.dev>
In-Reply-To: <146097@nixpkgs.nixlore.dev>
References: <146097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146097#issuecomment-2517231337
X-GitHub-Login: henriqueqc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the hostname on the Ubuntu machine to `nixos` and it also fails. So both NixOS and Ubuntu have the same behavior. It appears to be an upstream bug or a bug with the NTLM server.
