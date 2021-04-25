From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Sun, 25 Apr 2021 14:34:21 +0000
Message-ID: <119883.c826334573@nixpkgs.nixlore.dev>
In-Reply-To: <119883@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#issuecomment-826334573
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the `toString` I get `cannot compare a path with a string with context` during evaluation. I didn't have time to dig deeper myself.
