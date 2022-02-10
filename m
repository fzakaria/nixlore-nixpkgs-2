From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuget2nix: init at unstable-2022-02-08
Date: Thu, 10 Feb 2022 00:27:48 +0000
Message-ID: <158739.c1034352367@nixpkgs.nixlore.dev>
In-Reply-To: <158739@nixpkgs.nixlore.dev>
References: <158739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158739#issuecomment-1034352367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The functionality this program adds (the custom URLs) should be fairly trivial to implement in the current script. Because of the smaller dependency chain, the simplicity, and the code being more centralised, I think doing that is a better option.

This also avoids drawin in rust always into nuget and c# projects.
