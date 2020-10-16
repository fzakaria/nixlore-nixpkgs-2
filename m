From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 23:09:59 +0000
Message-ID: <100660.c710691182@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#issuecomment-710691182
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback everyone (@roberth & @doronbehar)
I have made the documentation much more explicit by going through an example Maven project with a dependency.
I demonstrate building the Maven repository using two strategies, building the JAR for use as a library & wrapping the JAR for it to be runnable.

If the documentation is pretty close to the mark, I'd like to be able to submit it and continue to iterate on it.
Further improvements (docbook or smaller nits) can be done in a follow-up I hope.
