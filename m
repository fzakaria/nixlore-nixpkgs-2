From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: cleanup using `statix` and `deadnix`
Date: Thu, 27 Oct 2022 18:03:48 +0000
Message-ID: <197108.c1293884253@nixpkgs.nixlore.dev>
In-Reply-To: <197108@nixpkgs.nixlore.dev>
References: <197108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197108#issuecomment-1293884253
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt, yeah, that was something I was on the fence about. It's definitely possible to collapse them, but my instinct was to only do so if there were more then two in a row. I think I was worried that other folks wouldn't like it for some reason. If it were completely up to me I'd do it. I'll add another commit.
