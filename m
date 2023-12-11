From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] davinci-resolve: 18.5.1 -> 18.6.2; add studio variant; various improvements
Date: Mon, 11 Dec 2023 05:45:20 +0000
Message-ID: <255577.c1849365350@nixpkgs.nixlore.dev>
In-Reply-To: <255577@nixpkgs.nixlore.dev>
References: <255577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255577#issuecomment-1849365350
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xvrqt Most likely `~/.local/share/DaVinciResolve/license` exists but is a file instead of a directory—it must be a directory. If fixing that doesn’t resolve, please open a new issue.
