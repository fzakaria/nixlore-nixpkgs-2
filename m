From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ferdi silently fails to connect to internal server
Date: Sun, 18 Jul 2021 10:10:12 +0000
Message-ID: <130509.c882032801@nixpkgs.nixlore.dev>
In-Reply-To: <130509@nixpkgs.nixlore.dev>
References: <130509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130509#issuecomment-882032801
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the fact that ferdi starts a "server" on one IP and tries to listen to it on another one sounds like an upstream bug to me tbh.
