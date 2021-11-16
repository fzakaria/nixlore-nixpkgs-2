From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a graphical configuration module which is enabled when wayland and or xserver is enabled
Date: Tue, 16 Nov 2021 21:57:05 +0000
Message-ID: <139984.c970714473@nixpkgs.nixlore.dev>
In-Reply-To: <139984@nixpkgs.nixlore.dev>
References: <139984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139984#issuecomment-970714473
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but you cannot use the protocol directly – you need a compositor – and that will be a service or a program.
