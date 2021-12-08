From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polari does not work
Date: Wed, 08 Dec 2021 19:07:10 +0000
Message-ID: <149685.c989112233@nixpkgs.nixlore.dev>
In-Reply-To: <149685@nixpkgs.nixlore.dev>
References: <149685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149685#issuecomment-989112233
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Polari requires some D-Bus services, e.g. `services.telepathy.enable = true;`

Also GNOME IRC is accessible over Matrix: https://matrix.to/#/#sysadmin:gnome.org
