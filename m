From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: validate /etc/tmpfiles.d content
Date: Wed, 22 Dec 2021 20:57:55 +0000
Message-ID: <151826.c999875953@nixpkgs.nixlore.dev>
In-Reply-To: <151826@nixpkgs.nixlore.dev>
References: <151826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151826#issuecomment-999875953
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about coming at it from the other direction and instead adding a typed interface to tmpfiles? that would also have the benefit of making much clearer what is actually happening without having to memorize/look up what each letter means every time.
