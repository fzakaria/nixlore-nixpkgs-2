From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: josm: build from source
Date: Mon, 28 Dec 2020 08:04:17 +0000
Message-ID: <107714.c751623500@nixpkgs.nixlore.dev>
In-Reply-To: <107714@nixpkgs.nixlore.dev>
References: <107714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107714#issuecomment-751623500
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a good idea but I would consider it very low priority unless there is a significant issue with the existing packaging. Note, however, that the `geo.scm` file is licensed under GPL3 and must _not_ be used as a reference and the person who performs the changes in josm should ideally not look inside that file at all.
