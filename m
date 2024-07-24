From: "SoSeDiK" <SoSeDiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode is set as default for 'inode/directory'. This cannot be configured otherwise
Date: Wed, 24 Jul 2024 09:14:15 +0000
Message-ID: <259239.c2247326355@nixpkgs.nixlore.dev>
In-Reply-To: <259239@nixpkgs.nixlore.dev>
References: <259239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259239#issuecomment-2247326355
X-GitHub-Login: SoSeDiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure your application is correct (check the .desktop file in store). E.g. for Nautilus it was `org.gnome.Nautilus.desktop` in my case.
