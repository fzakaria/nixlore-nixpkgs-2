From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] pythonPackages.pyotp: fix tests
Date: Thu, 08 Oct 2020 18:44:33 +0000
Message-ID: <100025.c705754372@nixpkgs.nixlore.dev>
In-Reply-To: <100025@nixpkgs.nixlore.dev>
References: <100025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100025#issuecomment-705754372
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I generally wouldn't open a backport PR until after the original is merged as someone may choose to do a rebase-merge, which would mean your original commit id wouldn't make it in.
