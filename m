From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd fails to build since systemd 246 upgrade
Date: Sun, 30 Aug 2020 10:34:19 +0000
Message-ID: <96663.c683403839@nixpkgs.nixlore.dev>
In-Reply-To: <96663@nixpkgs.nixlore.dev>
References: <96663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96663#issuecomment-683403839
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Yes, that makes it build. (Although I’m curious why the other copies of `rootprefix` in the adjacent lines aren’t affected.)
