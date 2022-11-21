From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/acme/server: regenerate certs
Date: Mon, 21 Nov 2022 16:12:48 +0000
Message-ID: <202054.c1322301258@nixpkgs.nixlore.dev>
In-Reply-To: <202054@nixpkgs.nixlore.dev>
References: <202054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202054#issuecomment-1322301258
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeings as the CA we generate is valid for 100 years, why don't we also do the same for the server cert?
