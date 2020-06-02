From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: init at 0.0.14
Date: Tue, 02 Jun 2020 19:07:44 +0000
Message-ID: <89142.c637749109@nixpkgs.nixlore.dev>
In-Reply-To: <89142@nixpkgs.nixlore.dev>
References: <89142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89142#issuecomment-637749109
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response - tested this so far with a single game and all steps worked fine though launching required providing a shell that included `wine`. I'm not quite sure if it would make sense to create a wrapper with `wine` as user may want to use different version depending on the game. Other than this LGTM.
