From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix IlmImf test timeout
Date: Tue, 04 Jul 2023 09:27:34 +0000
Message-ID: <240660.c1619885325@nixpkgs.nixlore.dev>
In-Reply-To: <240660@nixpkgs.nixlore.dev>
References: <240660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240660#issuecomment-1619885325
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the back and forth.  I took a look myself, and I found that CMake has a special syntax for this.  https://github.com/NixOS/nixpkgs/pull/241450
