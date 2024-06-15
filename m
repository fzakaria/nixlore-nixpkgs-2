From: "maksar" <maksar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHC loadArchive clang++ error on macOS
Date: Sat, 15 Jun 2024 12:53:33 +0000
Message-ID: <149942.c2169525876@nixpkgs.nixlore.dev>
In-Reply-To: <149942@nixpkgs.nixlore.dev>
References: <149942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149942#issuecomment-2169525876
X-GitHub-Login: maksar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@harryaskham JFYI we are still using this patch on 9.8.2 and it helps on darwin and doesn't hurt on linux.
