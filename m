From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moodle: phpfpm times out
Date: Mon, 09 Nov 2020 14:31:19 +0000
Message-ID: <103187.c724049538@nixpkgs.nixlore.dev>
In-Reply-To: <103187@nixpkgs.nixlore.dev>
References: <103187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103187#issuecomment-724049538
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it was an ipv6 routing error, which only broke moodle when you are logged in. So will close it.
