From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Wed, 24 Jun 2020 09:28:58 +0000
Message-ID: <91347.c648707949@nixpkgs.nixlore.dev>
In-Reply-To: <91347@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#issuecomment-648707949
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq I've taken your suggestion and changed it to only set CC when cross-compiling.
