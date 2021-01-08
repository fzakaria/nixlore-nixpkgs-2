From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 08 Jan 2021 02:46:13 +0000
Message-ID: <108562.c756512916@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-756512916
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a branch sitting locally right now where I have defined all the packages listed on Octave's [Community Packages](https://octave.sourceforge.io/packages.php) page. I have been rebasing it to keep it up to speed with the work done on this branch. Once we have reached agreement with how this looks, I want to merge those into here, before merging into `master`.

The reason I haven't added them here yet is because many of them have runtime dependencies that I need to account for, and I haven't gotten around to those yet.
