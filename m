From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt `mkDerivation` is slightly broken, redundant and should be deprecated
Date: Tue, 09 Jul 2024 16:50:51 +0000
Message-ID: <180841.c2218221636@nixpkgs.nixlore.dev>
In-Reply-To: <180841@nixpkgs.nixlore.dev>
References: <180841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180841#issuecomment-2218221636
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

presumably `rg 'libsForQt5\.callPackage'` or such, though I don't know if we are deprecating the `callPackage` as well or just the `mkDerivation`
