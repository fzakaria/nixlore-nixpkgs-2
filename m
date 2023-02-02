From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs manual build failure
Date: Thu, 02 Feb 2023 20:42:49 +0000
Message-ID: <214209.c1414347920@nixpkgs.nixlore.dev>
In-Reply-To: <214209@nixpkgs.nixlore.dev>
References: <214209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214209#issuecomment-1414347920
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is source info, it's in the `map` attribute (containing first line of the token and first line not belonging to the token). we're preparing a PR to improve the error message here substantially.
