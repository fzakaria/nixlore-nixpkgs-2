From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bypass staging-next] Merge pull request #157631 from ivanbrennan/re-add-alsa-lib-patch
Date: Thu, 10 Feb 2022 16:22:28 +0000
Message-ID: <158949.c1035120480@nixpkgs.nixlore.dev>
In-Reply-To: <158949@nixpkgs.nixlore.dev>
References: <158949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158949#issuecomment-1035120480
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case you can also fix the NixOS module that makes use of this misfeature. `libs.native` is not an ALSA config and we should not patch ALSA to add it.

Do you know more precisely where the problem is, or would it be possible for you to make a PR @L-as?
