From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Sun, 15 Oct 2023 20:51:51 +0000
Message-ID: <243432.c1763501002@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-1763501002
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the build succeeds now, now the only remaining issue is that the packages are out of date and upstream introduced [some other issues](https://github.com/bufbuild/protobuf-es/issues/526#issuecomment-1763470000) to the `package-lock.json` 😅.
