From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/starship: Allow using presets
Date: Sat, 14 Jan 2023 19:15:27 +0000
Message-ID: <210745.c1382892641@nixpkgs.nixlore.dev>
In-Reply-To: <210745@nixpkgs.nixlore.dev>
References: <210745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210745#issuecomment-1382892641
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe rather than presets we should allow merging multiple files. Or just allow passing `settingsFile` in addition to settings and allow user to merge whatever they want.
