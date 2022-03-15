From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] libressl: 3.4.1 -> 3.4.3, drop 3.2
Date: Tue, 15 Mar 2022 18:33:09 +0000
Message-ID: <164294.c1068327353@nixpkgs.nixlore.dev>
In-Reply-To: <164294@nixpkgs.nixlore.dev>
References: <164294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164294#issuecomment-1068327353
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't just delete a package in the stable branch. In extreme circumstances we can mark it `knownVulnerabilities`.
