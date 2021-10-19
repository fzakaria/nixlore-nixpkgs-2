From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj5320dw{lpr,cupswrapper}: init at 3.0.1-1
Date: Tue, 19 Oct 2021 17:38:20 +0000
Message-ID: <141813.c946950819@nixpkgs.nixlore.dev>
In-Reply-To: <141813@nixpkgs.nixlore.dev>
References: <141813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141813#issuecomment-946950819
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backup option is to wrap the driver with proot to bind /opt to the path in the nix store.
