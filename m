From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluxus: version `GLIBCXX_3.4.29' not found at runtime
Date: Tue, 13 Sep 2022 21:31:44 +0000
Message-ID: <190984.c1245974449@nixpkgs.nixlore.dev>
In-Reply-To: <190984@nixpkgs.nixlore.dev>
References: <190984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190984#issuecomment-1245974449
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the "correct" solution here would be building `mesa` with the old stdenv too (assuming such build could succeed)
