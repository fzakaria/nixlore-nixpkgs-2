From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula-java: build from source
Date: Mon, 11 Sep 2023 14:59:42 +0000
Message-ID: <254251.c1714064428@nixpkgs.nixlore.dev>
In-Reply-To: <254251@nixpkgs.nixlore.dev>
References: <254251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254251#issuecomment-1714064428
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably also needs `-DskipTests` to skip tests that fail on both Linux platforms.
