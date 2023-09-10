From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpdscribble: Listenbrainz implementation actually not supported
Date: Sun, 10 Sep 2023 09:52:37 +0000
Message-ID: <254365.c1712769702@nixpkgs.nixlore.dev>
In-Reply-To: <254365@nixpkgs.nixlore.dev>
References: <254365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254365#issuecomment-1712769702
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaict listenbrainz should support scrobbling with your musicbrainz ID as the username and listenbrainz authorization token as password (inside the passwordFile). What's not supported according to the issue is scrobbling the musicbrainz ID.
