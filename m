From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidsoap: use youtube-dl from PATH
Date: Mon, 12 Dec 2022 10:38:47 +0000
Message-ID: <205655.c1346250017@nixpkgs.nixlore.dev>
In-Reply-To: <205655@nixpkgs.nixlore.dev>
References: <205655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205655#issuecomment-1346250017
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we also don't specify espeak, but there is text2speech functionality for that in liquidsoap.

https://www.liquidsoap.info/doc-dev/protocols.html  does not list espeak as a protocol, my understanding is that text2wave is from "festival" which we don't have a package for
