From: "pdelbarba" <pdelbarba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Tue, 14 Nov 2023 06:51:47 +0000
Message-ID: <188719.c1809636635@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1809636635
X-GitHub-Login: pdelbarba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@graham33 How did you deal with the gasket dependency?  AFAICT this just builds the library but the gasket kernel driver is still needed.  There's a gasket package nixpkgs but it seems to be having severe kernel compatibility issues.
