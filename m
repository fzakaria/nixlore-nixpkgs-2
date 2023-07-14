From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tp smapi build with linux 6.4+
Date: Fri, 14 Jul 2023 10:57:31 +0000
Message-ID: <243449.c1635689109@nixpkgs.nixlore.dev>
In-Reply-To: <243449@nixpkgs.nixlore.dev>
References: <243449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243449#issuecomment-1635689109
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that OfBorg will build with whatever the latest kernel headers are (6.1.* at the time of writing), not 6.4, so you need to either check the build with 6.4+ manually or take my word for it.
