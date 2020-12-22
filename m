From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix compiling and linking the php plugin in uwsgi
Date: Tue, 22 Dec 2020 13:40:18 +0000
Message-ID: <97536.c749545073@nixpkgs.nixlore.dev>
In-Reply-To: <97536@nixpkgs.nixlore.dev>
References: <97536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97536#issuecomment-749545073
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gdamjan: anything with that package will fail, e.g.

right, for some reason php-opcache fails to compile on the latests master (for me), and I didn't catch the my error.

ps.
https://gist.github.com/gdamjan/4d75d7d9716a9f03a0129d264973ee5b
