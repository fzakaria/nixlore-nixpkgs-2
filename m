From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip does not work correctly with unicode file names
Date: Wed, 02 Mar 2022 12:08:56 +0000
Message-ID: <118612.c1056857659@nixpkgs.nixlore.dev>
In-Reply-To: <118612@nixpkgs.nixlore.dev>
References: <118612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118612#issuecomment-1056857659
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have also observed an issue related to Unicode in file names with `fetchzip` but it only affected Darwin. See: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-933322839
