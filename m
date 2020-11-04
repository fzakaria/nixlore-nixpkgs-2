From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 04 Nov 2020 07:32:38 +0000
Message-ID: <102503.c721562746@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#issuecomment-721562746
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @pl-semiotics! The [toltec-dev toolchain](https://github.com/toltec-dev/toolchain) seems to be able to replace the reMarkable toolchain with one using Crosstool-NG. And importantly the closed-source libqsgepaper Qt library as well. Do you think we could follow their example?
