From: "Algram" <Algram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-hyperion: fix build
Date: Sat, 10 Sep 2022 22:21:55 +0000
Message-ID: <190721.c1242813246@nixpkgs.nixlore.dev>
In-Reply-To: <190721@nixpkgs.nixlore.dev>
References: <190721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190721#issuecomment-1242813246
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it will start working now once flatbuffers gets released with the fix here:
https://github.com/google/flatbuffers/issues/7499

It is fixed on master but not on their latest version.
