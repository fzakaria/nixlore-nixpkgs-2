From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: include config in package
Date: Tue, 03 May 2022 20:31:57 +0000
Message-ID: <171422.c1116570646@nixpkgs.nixlore.dev>
In-Reply-To: <171422@nixpkgs.nixlore.dev>
References: <171422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171422#issuecomment-1116570646
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>since it's not part of upstream calamares' build by default, I'm not too enthusiastic about adding [default config]

that's fine



> Maybe it would make more sense to have `calamares-nixos` have `calamares-nixos-extensions` as a depencency or something similar?

that sounds good if it helps to have one package you can install and run
