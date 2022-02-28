From: "umeat" <umeat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth headset audio becomes choppy after entering Teams meeting
Date: Mon, 28 Feb 2022 22:07:57 +0000
Message-ID: <120807.c1054710000@nixpkgs.nixlore.dev>
In-Reply-To: <120807@nixpkgs.nixlore.dev>
References: <120807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120807#issuecomment-1054710000
X-GitHub-Login: umeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the reason is because teams was automatically switching the profile of my bluetooth headset to a dual channel mode where the quality of both the output and input are quite poor (as opposed to "sync" mode where the output is good, but there can be no input at all).

I understand that this is a bluetooth driver issue to do with proprietary software.
