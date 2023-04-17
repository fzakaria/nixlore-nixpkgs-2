From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: update dependencies
Date: Mon, 17 Apr 2023 19:46:06 +0000
Message-ID: <226660.c1511985419@nixpkgs.nixlore.dev>
In-Reply-To: <226660@nixpkgs.nixlore.dev>
References: <226660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226660#issuecomment-1511985419
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stweil Just set it to `sha256 = "";`, build once, and use the value from the error message.
