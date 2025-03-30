From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Sun, 30 Mar 2025 15:41:32 +0000
Message-ID: <244934.c2764619080@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2764619080
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't remember having that issue, but i assume you just need to escape the brackets since they are meant to be in the bash script.

https://nix.dev/manual/nix/2.25/language/string-literals
