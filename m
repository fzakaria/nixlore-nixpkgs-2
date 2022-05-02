From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Mon, 02 May 2022 19:25:12 +0000
Message-ID: <147986.c1115274892@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-1115274892
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gtk3 patchset is merged, hopefully that'll be enough to get this working. Could you rebase this? Or do you want to wait until the gtk3 change hits master before investing more time in this (the build will be very long for sure for firefox, I'm guessing).
