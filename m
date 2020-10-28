From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hass nabucasa.0.37.1
Date: Wed, 28 Oct 2020 22:55:44 +0000
Message-ID: <101958.c718254787@nixpkgs.nixlore.dev>
In-Reply-To: <101958@nixpkgs.nixlore.dev>
References: <101958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101958#issuecomment-718254787
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>Yeah, so the idea is that we pin an earlier version, like 0.14.1, locally in the package, to make it work, since the package apparently isn't compatible with newer ecdsa versions.</s>

On second thought, let's not do that. But please enable the hass-nabucasa tests.
