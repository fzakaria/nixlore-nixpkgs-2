From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-files: 6.4.0 -> 6.4.1
Date: Tue, 11 Jul 2023 09:45:40 +0000
Message-ID: <242750.c1630509000@nixpkgs.nixlore.dev>
In-Reply-To: <242750@nixpkgs.nixlore.dev>
References: <242750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242750#issuecomment-1630509000
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are [some issues](//github.com/elementary/files/issues/2236) when you do something after [*renaming a file and does not refresh and interact that file*]. They are not introduced in this bump and it looks like the fix will only happen in the gtk4 port.
