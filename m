From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: crash loop on start inside vmware guest
Date: Fri, 08 Oct 2021 00:53:20 +0000
Message-ID: <140513.c938255487@nixpkgs.nixlore.dev>
In-Reply-To: <140513@nixpkgs.nixlore.dev>
References: <140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140513#issuecomment-938255487
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will try to prepare a mutter & g-s-d 3.36 downgrade (as 3.36 is what upstream is using, maybe it is not useful in this issue, I want to backup this before elementary OS 7 is out so we can switch back at anytime) and a mutter & g-s-d 40/41 upgrade.

Update: 3.36 downgrade https://gist.github.com/bobby285271/d5f5a4d50cbb9bd35e16157756a975b9
Update: 41 upgrade https://gist.github.com/bobby285271/b12ef3743a779efc55dbd0f8b4803236

> It works for me before some changes...

To help me reproduce the issue, would you like to describe what changes did you make?
