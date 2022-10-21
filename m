From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: don't use the flask_login alias
Date: Fri, 21 Oct 2022 14:32:16 +0000
Message-ID: <197024.c1287050221@nixpkgs.nixlore.dev>
In-Reply-To: <197024@nixpkgs.nixlore.dev>
References: <197024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197024#issuecomment-1287050221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't phrase it quite correct: the python alias side is somehow broken so that ofborg is not detecting it. Or maybe it is not recursing which would also explain similar problems with gnome packages I found some time ago.
