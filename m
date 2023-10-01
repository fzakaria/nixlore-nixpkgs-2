From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 06:05:46 +0000
Message-ID: <255688.r1651839135@nixpkgs.nixlore.dev>
In-Reply-To: <255688@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#pullrequestreview-1651839135
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, so it seems your current commits messages don't conform, no worries! For comparison, here's how this should look.

![2023-10-01_07-59](https://github.com/NixOS/nixpkgs/assets/89321978/8332a380-12b6-4f6d-99eb-6abe650d20ec)

You can also go check out that PR to see how changes are structured #256675. What you want to change this is to use `git rebase -i HEAD~4` (here 4 it's number of commits you've made + 1), and then it will show you some text explaining it to you. DW, this is kinda hard.

If you can't get it to work, you can try a git tool, I don't know which ones are good.

Also, if you need help with doing this, or either approach I mentioned doesn't work out for you, please feel free to ask.
