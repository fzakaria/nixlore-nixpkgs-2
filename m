From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 16.1.0 -> 17.0.1 (quarkus)
Date: Sun, 03 Apr 2022 19:50:30 +0000
Message-ID: <167036.c1086936669@nixpkgs.nixlore.dev>
In-Reply-To: <167036@nixpkgs.nixlore.dev>
References: <167036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167036#issuecomment-1086936669
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also working on packaging the quarkus version and was planning on making all the changes at once in the same commit. I'm pretty far along in the process - the tests are working. The admin console doesn't yet, though and I'm not sure why yet. Also, a lot of cleanup of the module is still needed, but the core functionality is there.
