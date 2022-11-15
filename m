From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: init at 1.0.0-beta.7
Date: Tue, 15 Nov 2022 13:16:50 +0000
Message-ID: <191443.c1315299200@nixpkgs.nixlore.dev>
In-Reply-To: <191443@nixpkgs.nixlore.dev>
References: <191443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191443#issuecomment-1315299200
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir How are you feeling about this PR ?
Could you address Sandro's comment ? I think the simplest way would be to try to build without clang and see if it errors out.
Also there is beta-8 that came out, would you mind updating it ?
testing compilation right now on darwin. If it doesn't work, we will have to mark darwin as broken.
