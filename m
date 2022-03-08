From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Print commands as they are run on verbose flag
Date: Tue, 08 Mar 2022 17:06:34 +0000
Message-ID: <163346.c1062004022@nixpkgs.nixlore.dev>
In-Reply-To: <163346@nixpkgs.nixlore.dev>
References: <163346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163346#issuecomment-1062004022
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on some ideas by @aszlig I added all installer tests to the test closure, which should give us a good integration test that at least nothing broke that had an existing test.
