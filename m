From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Mon, 24 Oct 2022 11:07:18 +0000
Message-ID: <180469.c1288869634@nixpkgs.nixlore.dev>
In-Reply-To: <180469@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#issuecomment-1288869634
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somewhat disappointing it doesn't support multiple webauthn devices at the same time.

Feature-wise I'm thinking about looking into authentik next. It is a python/nodejs stack and I don't think I'll find any motivation to deal with that soon. Certainly not before 22.11.
