From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mailman updates
Date: Thu, 04 Jun 2020 21:33:38 +0000
Message-ID: <89459.c639131284@nixpkgs.nixlore.dev>
In-Reply-To: <89459@nixpkgs.nixlore.dev>
References: <89459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89459#issuecomment-639131284
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> importlib-resources no longer build on Python 2. 
>
> We should keep an older compatible version around for Python 2, this
> is a core package.

Turns out I misunderstood the build failure anyway.  Fixed now.
