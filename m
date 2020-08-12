From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Wed, 12 Aug 2020 21:40:58 +0000
Message-ID: <95226.c673124985@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-673124985
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AngelOnFira Yep, there's a helper called `fetchFromGitLab` which can be used. I'm not really sure how it integrates with LFS though since I think the archive it grabs doesn't include files from LFS.
