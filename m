From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa DriConf defaults are being ignored
Date: Sat, 06 Jun 2020 14:38:49 +0000
Message-ID: <89421.c640071310@nixpkgs.nixlore.dev>
In-Reply-To: <89421@nixpkgs.nixlore.dev>
References: <89421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89421#issuecomment-640071310
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@buckley310 I drafted #89657, which should fix this, but it currently doesn't work due to cyclic dependencies.
