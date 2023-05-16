From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Tue, 16 May 2023 16:09:06 +0000
Message-ID: <158968.c1549965612@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#issuecomment-1549965612
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pschyska I unfortunately don't know much about nix-prefetch and how it works, and I have trouble associating these error messages with an explanation how this patch may have caused them.

I think there already existed a couple of overridable fetchers before this patch, although I have forgotten which ones. You could try what happens with these, as a control.
