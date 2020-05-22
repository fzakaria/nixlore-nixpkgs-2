From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd: 3.3.21 -> 3.3.22, 3.4.8 -> 3.4.9
Date: Fri, 22 May 2020 09:19:07 +0000
Message-ID: <88575.c632590580@nixpkgs.nixlore.dev>
In-Reply-To: <88575@nixpkgs.nixlore.dev>
References: <88575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88575#issuecomment-632590580
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS test succeeds for 3.3, but fails for 3.4 (the passthru is misleading). However, 3.4 also failed the NixOS test before this PR, so I will assume it hasn't been broken any more or any less.
