From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74.extensions.iconv: fix error signalling
Date: Mon, 24 May 2021 17:05:38 +0000
Message-ID: <124075.c847198194@nixpkgs.nixlore.dev>
In-Reply-To: <124075@nixpkgs.nixlore.dev>
References: <124075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124075#issuecomment-847198194
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the work around has been merged as described in the commit and the [accompanying issue](https://bugs.php.net/bug.php?id=48147), I would probably prefer to keep using it – my main goal is to have an environment that is similar to other Linux distros for CI purposes.
