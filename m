From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Thu, 09 Jul 2020 13:56:27 +0000
Message-ID: <91504.c656143051@nixpkgs.nixlore.dev>
In-Reply-To: <91504@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#issuecomment-656143051
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of them, yes. With mixed results. [dleyna-core](https://github.com/intel/dleyna-core/pull/50) is inactive, GDM [succeeded](https://gitlab.gnome.org/GNOME/gdm/-/merge_requests/27), with generic variable in the end. I also recall discussing xdg-dektop-portal and evolution with their respective authors (probably on IRC as I cannot find it) and I did not manage to convince them. Not sure I would even convince myself – environment variables are terrible mechanism. But unfortunately we do not have much options.
