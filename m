From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Flashback Error while upgrading to 21.05
Date: Tue, 29 Jun 2021 13:02:29 +0000
Message-ID: <128548.c870579602@nixpkgs.nixlore.dev>
In-Reply-To: <128548@nixpkgs.nixlore.dev>
References: <128548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128548#issuecomment-870579602
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we would only backport the fix since there are new extra restrictions on the desktop file names but that would probably be too much effort. If someone wants to open a backport PR, feel free.
