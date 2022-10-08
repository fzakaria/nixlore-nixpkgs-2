From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: enable check
Date: Sat, 08 Oct 2022 15:56:50 +0000
Message-ID: <194829.c1272347422@nixpkgs.nixlore.dev>
In-Reply-To: <194829@nixpkgs.nixlore.dev>
References: <194829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194829#issuecomment-1272347422
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, we can try do that and see if ofborg is happy on all four platforms. If the test runs well, not flaky and does not take too much time / resource to run we surely can do that.

---

Edit:

```
running tests
?       github.com/gohugoio/hugo        [no test files]
```

Actually I guess we are not running any tests at this moment :upside_down_face:
