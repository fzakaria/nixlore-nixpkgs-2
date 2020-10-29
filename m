From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Thu, 29 Oct 2020 16:14:31 +0000
Message-ID: <101933.c718860769@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-718860769
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused - you opened this PR as a non draft, and [it seems](https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-718037705) the build fails here. OTH [you said that my PR makes julia compile](https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-718834464), whereas [someone else said that my PR fails to build](https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-717624363). confused

Okay. Let me try to recap. 

I opened this pull request before I knew about #98043. My pull request also works for me locally and I get a working binary from my pull request. I have to admit that I do not really know how to get all the other tests done locally before issuing a pull request.

After I posted my pull request, someone else pointed out that #98043 exists and then I was not sure what to do about my pull request. I then tried to compile #98043 and that compiles for me locally.

Does that make sense now?

Edit: And also I did not know you could open pull request as a draft either. I am not doing it frequently enough to have come across that since they introduced it in 2019.
