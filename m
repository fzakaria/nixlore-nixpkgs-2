From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop 1.11.35 broken due to shader compilation issues
Date: Wed, 16 Aug 2023 09:50:52 +0000
Message-ID: <244486.c1680302575@nixpkgs.nixlore.dev>
In-Reply-To: <244486@nixpkgs.nixlore.dev>
References: <244486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244486#issuecomment-1680302575
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logseq also suffers from this, I reported this upstream. https://github.com/logseq/logseq/issues/10031
It could make sense though to escalate this to the electron level, to make that runtime handle such conditions automatically.
