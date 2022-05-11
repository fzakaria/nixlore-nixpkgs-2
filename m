From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ansible-lint: 6.0.2 -> 6.2.1
Date: Wed, 11 May 2022 23:41:06 +0000
Message-ID: <172564.c1124386916@nixpkgs.nixlore.dev>
In-Reply-To: <172564@nixpkgs.nixlore.dev>
References: <172564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172564#issuecomment-1124386916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not using that file because the version pins are not working for our packaging. https://github.com/ansible/ansible-lint/blob/v6.1.0/setup.cfg is relevant for the package.
