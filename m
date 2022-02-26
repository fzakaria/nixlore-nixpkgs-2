From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ftp: use resholve.mkDerivation
Date: Sat, 26 Feb 2022 17:50:46 +0000
Message-ID: <157338.c1052377945@nixpkgs.nixlore.dev>
In-Reply-To: <157338@nixpkgs.nixlore.dev>
References: <157338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157338#issuecomment-1052377945
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Finally had some time to take a look! I think what you are doing with resholve is a good effort to make shell packages more dependable and reproducible.

❤️ 

> Ofcourse this makes the package definition a lot more complex to work on and i don't think i have yet understood all the details of how resholve works. So expect some some questions from me when updates to the package are necessary :)

Certainly. Happy to answer questions any time. You can also find me on the NixOS Matrix instance or Discourse if you want to talk outside of the context of an issue or PR thread.

> I did some manual testing on NixOS so you can add a check mark to the "x86_64-linux" box.

Thanks for giving it a shake. I've marked x86_64-linux and opened for review.
