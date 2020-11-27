From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update upstream git repository for safe-rm
Date: Fri, 27 Nov 2020 11:54:21 +0000
Message-ID: <101386.c734799168@nixpkgs.nixlore.dev>
In-Reply-To: <101386@nixpkgs.nixlore.dev>
References: <101386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101386#issuecomment-734799168
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sometimes it works but 3 out of 4 times it does not.

Yes, sometimes it works because we merge master into the other branches. We need a GH Action to do these merges more often https://github.com/NixOS/nixpkgs/issues/104594
