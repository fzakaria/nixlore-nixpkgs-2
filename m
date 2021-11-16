From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Tue, 16 Nov 2021 20:50:57 +0000
Message-ID: <137028.c970667890@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-970667890
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Having looked at all of this in more detail now, it could be significantly simpler if we threw the `scanSnap` options out, although they were only introduced semi-recently, and so are probably still in use: #132074

yes I introduced them and I’d like them to stay.
