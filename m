From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfitsio: 4.2.0 -> 4.3.0
Date: Fri, 28 Jul 2023 17:19:09 +0000
Message-ID: <245876.c1656039674@nixpkgs.nixlore.dev>
In-Reply-To: <245876@nixpkgs.nixlore.dev>
References: <245876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245876#issuecomment-1656039674
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you help me fixing the Darwin compiling issue ?

Try adding `curl` to `buildInputs`
