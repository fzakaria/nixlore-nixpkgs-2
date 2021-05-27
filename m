From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Thu, 27 May 2021 03:04:39 +0000
Message-ID: <124181.c849282089@nixpkgs.nixlore.dev>
In-Reply-To: <124181@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#issuecomment-849282089
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with my SDRPlay and it does work with CubicSDR and GQRX. 

It looks like the OfBorg error might be due to it not liking something about the use makeOverridable. I'm not sure of the fix for that.
