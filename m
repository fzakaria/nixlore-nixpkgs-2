From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fs2-knossos: init at 0.14.3
Date: Mon, 19 Jun 2023 18:07:13 +0000
Message-ID: <236650.c1597564689@nixpkgs.nixlore.dev>
In-Reply-To: <236650@nixpkgs.nixlore.dev>
References: <236650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236650#issuecomment-1597564689
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out we didn't need to set ``QT_QPA_PLATFORM``, this is a problem with GNOME, not the package.
