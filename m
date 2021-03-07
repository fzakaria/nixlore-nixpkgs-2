From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytfzf: init at 1.0.0
Date: Sun, 07 Mar 2021 22:06:15 +0000
Message-ID: <115340.c792361899@nixpkgs.nixlore.dev>
In-Reply-To: <115340@nixpkgs.nixlore.dev>
References: <115340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115340#issuecomment-792361899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to use `makeWrapper` instead of patching in absolute paths. That also makes updating easier.
