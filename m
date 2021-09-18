From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsm-client package: broken on 20.09 due to "patchelf: unsupported overlap of SHT_NOTE and PT_NOTE"
Date: Sat, 18 Sep 2021 18:39:08 +0000
Message-ID: <106257.c922353595@nixpkgs.nixlore.dev>
In-Reply-To: <106257@nixpkgs.nixlore.dev>
References: <106257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106257#issuecomment-922353595
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, thanks for investigating this intricate issue!
I'm sorry to say that I am unable to verify, as that server where I used tsm never got the upgrade to 21.05 and is decomissioned now. :sweat_smile: 

:+1: for updating tsm-client to the latest version, that'll be helpful for the next time. :)

As the patchelf issues also appeared in other contexts and were reproduced by other people, and are presumably fixed now, I'll proceed and close this issue.
