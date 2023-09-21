From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.173.4 -> 3.173.20, stop using nixpkgs electron
Date: Thu, 21 Sep 2023 07:24:30 +0000
Message-ID: <247061.c1729002240@nixpkgs.nixlore.dev>
In-Reply-To: <247061@nixpkgs.nixlore.dev>
References: <247061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247061#issuecomment-1729002240
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/241831 showed some benefits from using the nixpkgs's electron, rather than standardnotes's. Is it worth investigating why standardnotes with nixpkgs's electron has this issue, or filing upstream somewhere? cc @squalus 

FWIW, https://github.com/NixOS/nixpkgs/pull/245140 has since updated the package from 3.166.9 to 3.167.2.
