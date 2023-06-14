From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install does not have rmdir in PATH
Date: Wed, 14 Jun 2023 14:23:25 +0000
Message-ID: <237765.c1591322420@nixpkgs.nixlore.dev>
In-Reply-To: <237765@nixpkgs.nixlore.dev>
References: <237765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237765#issuecomment-1591322420
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it actually seems that `rmdir` is still needed if the installation went succesfully:

![image](https://github.com/NixOS/nixpkgs/assets/133679226/2b884f4f-c5c2-4c11-b056-d19c376b0741)
