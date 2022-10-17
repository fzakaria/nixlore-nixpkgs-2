From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Mon, 17 Oct 2022 13:28:04 +0000
Message-ID: <196149.r1144159078@nixpkgs.nixlore.dev>
In-Reply-To: <196149@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#pullrequestreview-1144159078
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly looks good

IDK if I would wrap in `less` though since it probably picks up `$PAGER`?
Most systems have less or a `$PAGER` set already
