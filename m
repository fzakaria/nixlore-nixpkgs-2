From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Fri, 10 Sep 2021 18:00:16 +0000
Message-ID: <136897.c917101580@nixpkgs.nixlore.dev>
In-Reply-To: <136897@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#issuecomment-917101580
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that `cupswrapper` uses the `driver`. I printed a page through cups, it worked. I suppose that means that everything is fine.

> Does cupswrapper package need some substituting to know about the driver package paths?

It works as it is atm, not sure if I understand the question.
