From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki does not pick up gtk theme
Date: Thu, 06 Apr 2023 02:50:57 +0000
Message-ID: <126630.c1498416910@nixpkgs.nixlore.dev>
In-Reply-To: <126630@nixpkgs.nixlore.dev>
References: <126630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126630#issuecomment-1498416910
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be fixed by https://github.com/NixOS/nixpkgs/pull/221229

Want to test?

That said, anki is a qt application, so theming might require some qt configuration too. Do other qt applications theme correctly for you?
