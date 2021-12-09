From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Thu, 09 Dec 2021 00:29:41 +0000
Message-ID: <105038.c989338483@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-989338483
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@larsr Although 3.9.6 -> 3.9.7 was reverted for other reasons as you describe, the patch to fix this problem was included for 3.9.6 here: https://github.com/NixOS/nixpkgs/pull/146477
