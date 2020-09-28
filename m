From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Streaming `toPretty`
Date: Mon, 28 Sep 2020 15:51:39 +0000
Message-ID: <98761.c700121988@nixpkgs.nixlore.dev>
In-Reply-To: <98761@nixpkgs.nixlore.dev>
References: <98761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98761#issuecomment-700121988
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, constructing a data structure of streaming values (and consuming those) is a task that is completely orthogonal to how things are formatted. Same goes with indentation/pretty printing of multiline values.
