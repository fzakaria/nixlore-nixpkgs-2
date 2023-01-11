From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xournalpp is missing icons
Date: Wed, 11 Jan 2023 23:04:12 +0000
Message-ID: <210182.c1379593537@nixpkgs.nixlore.dev>
In-Reply-To: <210182@nixpkgs.nixlore.dev>
References: <210182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210182#issuecomment-1379593537
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's an upstream issue that's already known: https://github.com/xournalpp/xournalpp/issues/3945
Apparently there was a PR about it that was merged 2 weeks ago in https://github.com/xournalpp/xournalpp/pull/4544, and I've confirmed that the issue is fixed on master, so we'll get the fix with the next release of Xournal++ :)

Screenshot of Xournalpp built from master:
![xournalpp_fix](https://user-images.githubusercontent.com/74795488/211936914-ab141819-e4e0-4fc1-830a-b9f8d8a24d92.png)
