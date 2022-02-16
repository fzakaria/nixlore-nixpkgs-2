From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNSS_SDR: add -DENABLE_OSMOSDR=ON to build flags
Date: Wed, 16 Feb 2022 21:06:35 +0000
Message-ID: <159996.c1042310947@nixpkgs.nixlore.dev>
In-Reply-To: <159996@nixpkgs.nixlore.dev>
References: <159996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159996#issuecomment-1042310947
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's possible, now building with that flag. How can I best test if it actually works?

Note: it does log this at least: " * ENABLE_OSMOSDR, Enables Osmosdr_Signal_Source and RtlTcp_Signal_Source for using RF front-ends compatible with the OsmoSDR driver. Requires gr-osmosdr."

Note 2: It does at least build with that flag enabled :)
