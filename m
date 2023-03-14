From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-bin: input methods do not work
Date: Tue, 14 Mar 2023 22:12:28 +0000
Message-ID: <147989.c1468910063@nixpkgs.nixlore.dev>
In-Reply-To: <147989@nixpkgs.nixlore.dev>
References: <147989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147989#issuecomment-1468910063
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using anki or anki-bin?

For me, using `QT_IM_MODULE=ibus` + anki from `anki-bin`, this issue still reproduces.
anki launches, I can use it normally, but switching input methods doesn't work on its input fields, so I think this is still an issue.
