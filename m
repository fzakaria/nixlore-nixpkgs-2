From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrent7z: init at 1.3
Date: Mon, 27 Dec 2021 14:07:48 +0000
Message-ID: <152228.c1001585696@nixpkgs.nixlore.dev>
In-Reply-To: <152228@nixpkgs.nixlore.dev>
References: <152228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152228#issuecomment-1001585696
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The linux directory has some man-files, can we install those or are they from normal 7z?

I'm afraid those are for normal 7z. Running `t7z` gives the user all information needed for standard usage. (I might nudge/help the author with updating the man files in the future.)
