From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expand support for and document systemd-cryptenroll
Date: Thu, 07 Oct 2021 10:56:28 +0000
Message-ID: <139433.c937680856@nixpkgs.nixlore.dev>
In-Reply-To: <139433@nixpkgs.nixlore.dev>
References: <139433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139433#issuecomment-937680856
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@j0hax you might want to take a look at https://github.com/NixOS/nixpkgs/pull/139864, which should provide some guidelines, and verify this actually works with non-root partitions and `/etc/crypttab`.
