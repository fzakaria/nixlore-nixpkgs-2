From: "bjorn" <bjorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Wed, 08 Feb 2023 10:23:07 +0000
Message-ID: <189504.c1422365903@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1422365903
X-GitHub-Login: bjorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @milahu, that worked for me!

Unfortunately I ran into other issues with setting up my development environment (cmake not finding xkb when depending on QtGui private, which was beyond me to solve), so for now I've switched back to a more traditional distribution.
