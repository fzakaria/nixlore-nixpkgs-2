From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quarto: added platforms.all
Date: Fri, 06 Oct 2023 20:20:10 +0000
Message-ID: <259443.c1751360339@nixpkgs.nixlore.dev>
In-Reply-To: <259443@nixpkgs.nixlore.dev>
References: <259443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259443#issuecomment-1751360339
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are two `runhook preInstall`-s, the 2nd one should be `runhook postInstall`
