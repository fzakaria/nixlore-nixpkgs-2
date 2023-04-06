From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Thu, 06 Apr 2023 08:48:44 +0000
Message-ID: <221862.c1498706247@nixpkgs.nixlore.dev>
In-Reply-To: <221862@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#issuecomment-1498706247
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello ! Sorry for the downtime !

Applied the suggestions, still building on x86_64 and aarch64 :)
The update scripts now base itself on the provided sha256 sums in the release page (making the build slightly more secure, and *substantially* faster)
