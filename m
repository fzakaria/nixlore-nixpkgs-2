From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Wed, 21 Sep 2022 02:06:35 +0000
Message-ID: <191770.c1253116920@nixpkgs.nixlore.dev>
In-Reply-To: <191770@nixpkgs.nixlore.dev>
References: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770#issuecomment-1253116920
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My set of PRs to get rid of ~all remaining -dev dependencies from `pkgs.steam`. Adding those here since they're very related, mostly the same set of packages and the same fixes:

- [x] #192162 
- [x] #192164
- [x] #192165 
- [x] #192166
