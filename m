From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opentelemetry additions
Date: Mon, 24 Jul 2023 14:28:27 +0000
Message-ID: <245028.c1648026793@nixpkgs.nixlore.dev>
In-Reply-To: <245028@nixpkgs.nixlore.dev>
References: <245028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245028#issuecomment-1648026793
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since aiohttp is needed as a propagatedBuildInput I didn't add an optional dependency, it wouldn't have made sense.

let me know if anything else.
