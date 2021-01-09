From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rmview: init at 2.1
Date: Sat, 09 Jan 2021 02:59:53 +0000
Message-ID: <108798.c757084375@nixpkgs.nixlore.dev>
In-Reply-To: <108798@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798#issuecomment-757084375
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The segfault happens because you enabled sandboxing on Darwin.
