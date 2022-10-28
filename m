From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: move enable option out of let in
Date: Fri, 28 Oct 2022 02:56:42 +0000
Message-ID: <197867.c1294383386@nixpkgs.nixlore.dev>
In-Reply-To: <197867@nixpkgs.nixlore.dev>
References: <197867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197867#issuecomment-1294383386
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that makes sense.

I think if this goes in it either needs a doc change like you asked for, or to also toggle the getty service so it does what the current docs imply.
