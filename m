From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnm: init, libproxy: use libnm instead of full networkmanager
Date: Fri, 21 Jul 2023 18:37:04 +0000
Message-ID: <241762.c1646098309@nixpkgs.nixlore.dev>
In-Reply-To: <241762@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762#issuecomment-1646098309
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, runtime closure improvements are useless if you cannot use the dependency due to build closure size.
