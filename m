From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: init at 1.1.0
Date: Fri, 17 Dec 2021 22:11:22 +0000
Message-ID: <151136.c997060803@nixpkgs.nixlore.dev>
In-Reply-To: <151136@nixpkgs.nixlore.dev>
References: <151136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151136#issuecomment-997060803
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the steam-native-run as explained in https://github.com/NixOS/nixpkgs/pull/85658 just solves everything, minigalaxy runs fine and propose to log-in on GOG and also run the games fine (there are exceptions though like old games requiring i386 libs).

On plasma desktop this program has the issue issue as reported on https://github.com/NixOS/nixpkgs/issues/149812 , I tested with Xfce and it works fine.
