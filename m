From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linthesia: init at 0.8.0
Date: Mon, 07 Feb 2022 19:12:09 +0000
Message-ID: <157455.c1031820964@nixpkgs.nixlore.dev>
In-Reply-To: <157455@nixpkgs.nixlore.dev>
References: <157455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157455#issuecomment-1031820964
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you contacted upstream about compatibility with SDL_ttf 2.0.18?  Unless it is NixOS-specific problem with its integration, I don't think rushing inclusion of linthesia with SDL_ttf 2.0.15 is the right thing to do here and linthesia should be fixed instead.
