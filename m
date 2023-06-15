From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: investigate wayland session support
Date: Thu, 15 Jun 2023 16:43:04 +0000
Message-ID: <237954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237954
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in title, this is added in https://github.com/elementary/session-settings/commit/cb1176bca8ac84c08f6c2cc62654516c5447a6bb, and should be part of Pantheon 8 (note that next release is 7.1).

I have some initial success with ac706f7fce97e418a1da01a74615f75dbe2947e7 (***don't test this**, there are [many issues](https://github.com/orgs/elementary/projects/118) right now*), though compared to https://mastodon.online/@danirabbit/110538647239625497 I might want to specifically investigate the weird dock position

![](https://github.com/NixOS/nixpkgs/assets/20080233/65771f28-06f1-4757-a975-3ca960ef67c1)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237954
