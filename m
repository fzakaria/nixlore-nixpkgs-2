From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mirage-im: not working
Date: Wed, 18 Jan 2023 02:46:23 +0000
Message-ID: <211066.c1386397107@nixpkgs.nixlore.dev>
In-Reply-To: <211066@nixpkgs.nixlore.dev>
References: <211066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211066#issuecomment-1386397107
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smells like the QML cache issue. Trying clearing out mirage/qml related looking things under `~/.cache`.
