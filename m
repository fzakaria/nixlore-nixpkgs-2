From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: upgrade default version to 5
Date: Mon, 01 Nov 2021 19:30:30 +0000
Message-ID: <133495.c956525632@nixpkgs.nixlore.dev>
In-Reply-To: <133495@nixpkgs.nixlore.dev>
References: <133495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133495#issuecomment-956525632
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only superficially looked at the test. It compares the output from `mrsh` (unchanged) to ouput from `bash` on the same test script (bash changed from 4 to 5). Let me try to dig the details out.
