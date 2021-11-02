From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper produces wrapper script with bad interpreter?
Date: Tue, 02 Nov 2021 19:28:31 +0000
Message-ID: <143323.c958101760@nixpkgs.nixlore.dev>
In-Reply-To: <143323@nixpkgs.nixlore.dev>
References: <143323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143323#issuecomment-958101760
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the code is running in an impure environment, then it's subject to impure behavior.
