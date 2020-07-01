From: "framp" <framp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl530Packages.PerconaToolkit doesn't exec (Exec format error)
Date: Wed, 01 Jul 2020 08:41:35 +0000
Message-ID: <91419.c652280955@nixpkgs.nixlore.dev>
In-Reply-To: <91419@nixpkgs.nixlore.dev>
References: <91419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91419#issuecomment-652280955
X-GitHub-Login: framp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for confirming it doesn't work on linux, I removed the `isDarwin` check from my PR
