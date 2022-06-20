From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: withRecursion: don't break attr-sets with special attrs
Date: Mon, 20 Jun 2022 07:32:29 +0000
Message-ID: <168374.c1160079925@nixpkgs.nixlore.dev>
In-Reply-To: <168374@nixpkgs.nixlore.dev>
References: <168374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168374#issuecomment-1160079925
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like, these functions do not do anything complicated, yet they are getting absurdly complex.
