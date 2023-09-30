From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Sat, 30 Sep 2023 08:44:40 +0000
Message-ID: <258058.c1741717031@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-1741717031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it loses torrent configuration in a way that downgrading does not restore. This is quite painful if you have large amount of affected torrents that you have configured. Thankfully, I had backups or I would be very annoyed.
