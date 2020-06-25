From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: init at 1.0.0b12
Date: Thu, 25 Jun 2020 22:40:59 +0000
Message-ID: <91448.c649853351@nixpkgs.nixlore.dev>
In-Reply-To: <91448@nixpkgs.nixlore.dev>
References: <91448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91448#issuecomment-649853351
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it doesn't create a bin wrapper, it must be started with `python -m`.

I wonder why they didn't do that, it's like 4 lines in a setup.py
