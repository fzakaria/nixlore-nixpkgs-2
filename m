From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: topgrade 6.8.0 fails to build on MacOs (darwin)
Date: Wed, 21 Apr 2021 16:33:43 +0000
Message-ID: <119866.c824198862@nixpkgs.nixlore.dev>
In-Reply-To: <119866@nixpkgs.nixlore.dev>
References: <119866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119866#issuecomment-824198862
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like a c compiler is run against c++ code to me with a cursory look.
