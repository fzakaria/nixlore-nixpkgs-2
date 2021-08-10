From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulseaudio: preserve vapi files
Date: Tue, 10 Aug 2021 18:47:25 +0000
Message-ID: <124913.c896230053@nixpkgs.nixlore.dev>
In-Reply-To: <124913@nixpkgs.nixlore.dev>
References: <124913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124913#issuecomment-896230053
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This error also occurs when building `pkgs.libical`

So libical is broken on staging. I'm not sure how to address that, but in the meantime, I think you can squash all commits of the PR, and we can recheck later.
