From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hnix: unbreak
Date: Thu, 13 May 2021 12:47:55 +0000
Message-ID: <122706.c840532285@nixpkgs.nixlore.dev>
In-Reply-To: <122706@nixpkgs.nixlore.dev>
References: <122706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122706#issuecomment-840532285
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arrived too late to the party.

@sternenseemann Thanks :partying_face:.

https://github.com/NixOS/nixpkgs/pull/122706#issuecomment-840447881 & https://github.com/NixOS/nixpkgs/pull/122706#issuecomment-840493972 It is interesting, since my main strategy always to go to use overrides. See it as design & package stores misalignment & that out of Stackage line overrides can be handled in an automatic manner someday.

---

https://github.com/NixOS/nixpkgs/pull/122706#issuecomment-839722319

@sorki - Somehow notification did not arrive. Checked the settings, settings everywhere seems Ok and allow those notifications.

![Screenshot-2021-05-13-16:05:43](https://user-images.githubusercontent.com/20933385/118129635-17ad4680-b405-11eb-937b-9e7a506f18d3.png)

You are a member, I am a member - no notification - weird. Internet so far did not provided info. I receive Zero Hydra Failures group team mentions, but not Haskell-Nix, bummer, need to figure that one out.

---

This sort of backporting patching seems interesting.

> I share your concern that it will be annoying for downstream users if we override.

I do not understand why. Please, @maralorn, can you help understand why?
