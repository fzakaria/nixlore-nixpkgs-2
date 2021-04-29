From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Thu, 29 Apr 2021 04:22:12 +0000
Message-ID: <120489.c828929815@nixpkgs.nixlore.dev>
In-Reply-To: <120489@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#issuecomment-828929815
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, I guess we can set the filesize of the amazon image to unblock the channel? maybe we can set it to auto again when we reduce the size of the image somehow of raise the limit?
