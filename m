From: "EuAndreh" <EuAndreh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Tue, 03 Nov 2020 23:02:09 +0000
Message-ID: <102668.c721419261@nixpkgs.nixlore.dev>
In-Reply-To: <102668@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#issuecomment-721419261
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jonathan Ringer <notifications@github.com> writes:

> Whats the value added to nixpkgs by adding this? the package seems to
> be a personal project with no release management (other than uploads
> to pypi). https://github.com/mondeja/mdpo

TBH, I didn't weighted this too much when packaging it. I haven't
encountered this type of discussion before, too.

Both PRs I've done are valuable tools for doing translations, and I find
them to be useful in a general sense, rather than personally only to me.

I have on my OS a few derivations packaged just for me and a few with
tweaked attributes, but both `sphinx-intl` and `mdpo` I don't think fit
the same category.

That is the value it adds to nixpkgs: translation tools I've packaged
for myself made available for other people.

What are you looking for other than the pypi releases?
