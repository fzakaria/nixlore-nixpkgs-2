From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace requires a tgz archive that is unavailable to download
Date: Thu, 01 Dec 2022 12:27:44 +0000
Message-ID: <199320.c1333694507@nixpkgs.nixlore.dev>
In-Reply-To: <199320@nixpkgs.nixlore.dev>
References: <199320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199320#issuecomment-1333694507
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should be what you're looking for: https://github.com/NixOS/nixpkgs/pull/196585

I have added a backport tag, so once it's merged it should also reach NixOS 22.11. Maybe try pinging someone with merge permissions on Matrix :)
