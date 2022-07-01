From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit ignore deepClone and does a shallow clone anyway
Date: Fri, 01 Jul 2022 18:08:23 +0000
Message-ID: <179788.c1172594932@nixpkgs.nixlore.dev>
In-Reply-To: <179788@nixpkgs.nixlore.dev>
References: <179788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179788#issuecomment-1172594932
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you give a real-world scenario for deepClone? All the ones in Nixpkgs are broken, with or without the optimisation.

AFAICT your reproducer merely checks whether a clone is sparse?
