From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Fri, 17 Jan 2025 16:57:05 +0000
Message-ID: <195231.c2598788124@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#issuecomment-2598788124
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does Vikunja itself not send CORS headers when accessing the API though?

Edit: Can confirm accesing it works after allowing CORS, but now I'm stuck at logging into the OIDC provider using my Passkey :clown_face:
