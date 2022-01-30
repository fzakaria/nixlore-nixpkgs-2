From: "dduan" <dduan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.4.2 -> 5.5.2
Date: Sun, 30 Jan 2022 02:02:08 +0000
Message-ID: <156291.c1025050247@nixpkgs.nixlore.dev>
In-Reply-To: <156291@nixpkgs.nixlore.dev>
References: <156291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156291#issuecomment-1025050247
X-GitHub-Login: dduan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedbacks @dtzWill, @trepetti! Looking back, I did a pretty poor job explaining some of the changes in the original patch. I won't make you go through them now. Instead...

...I've added back the centralized versions per your suggestions! And I've also taken the liberty to organize some of the comments throughout the source file to make them appear in better context.

While we were here, I might as well tell you about this [script](https://github.com/dduan/SwiftOnNix) that I intend to use to automate future Swift releases :)
