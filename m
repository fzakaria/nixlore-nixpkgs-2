From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: Fix plugin support
Date: Fri, 25 Jun 2021 20:52:00 +0000
Message-ID: <127931.c868826921@nixpkgs.nixlore.dev>
In-Reply-To: <127931@nixpkgs.nixlore.dev>
References: <127931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127931#issuecomment-868826921
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work, will package some additional plugins soon!

> @dpausp I added `discourse-yearly-review` now and can't reproduce your issue - it looks like it works just fine, so not sure what's going on there 🤷

I still don't know either but it works with your code now :)

Built again with the other plugins I mentioned before and everything builds now. Tried out the `discourse-chat-integration` plugin with Matrix, `discourse-canned-replies`, `discourse-solved` and `discourse-spoiler-alert` which all work as expected.
