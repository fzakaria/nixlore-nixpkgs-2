From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Sun, 27 Dec 2020 21:52:21 +0000
Message-ID: <107747.c751520155@nixpkgs.nixlore.dev>
In-Reply-To: <107747@nixpkgs.nixlore.dev>
References: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-751520155
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean that our policy should be consistent - we should either use our blas or Accelerate's blas and currently the situation seems a bit self inconsistent.
