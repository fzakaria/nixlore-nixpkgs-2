From: "askeladd123" <askeladd123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Mon, 09 Dec 2024 23:31:41 +0000
Message-ID: <193880.c2529781619@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-2529781619
X-GitHub-Login: askeladd123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lychronicity 
> Yes, this has already been brought up, along with working configurations.  There is even one such configuration on the unofficial NixOS Wiki, including a fix for the $PATH issue.  However, I think the other comments here (including myself) show that there is still sufficient interest in an actual NixOS module on par with `programs.fish`.

Do you have a link for this? I couldn't find it. A configuration where Nushell is default user shell and has correct PATH / binaries.

**edit**: the reason Nushell as default shell did not have correct binaries in my case was home manager.
