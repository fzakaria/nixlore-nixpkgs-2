From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint: freeze deps and fix build
Date: Wed, 24 Jun 2020 16:43:57 +0000
Message-ID: <91417.c648934799@nixpkgs.nixlore.dev>
In-Reply-To: <91417@nixpkgs.nixlore.dev>
References: <91417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91417#issuecomment-648934799
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elohmeier Does `uvloop` build for you?  For me it hangs in the `test_sock_cancel_add_reader_race` test.
