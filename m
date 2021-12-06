From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Mon, 06 Dec 2021 07:30:11 +0000
Message-ID: <148779.c986509208@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-986509208
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `escrotum`: upstream already supports python3. PR to update nixpkgs: https://github.com/NixOS/nixpkgs/pull/148910
- `avro-cpp`: python seems to be a build-only dependency and avro-cpp builds fine with python3. https://github.com/NixOS/nixpkgs/pull/148914
