From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kubecolor:_0.0.21_->_0.0.25,_switch_back_to_ups?= =?utf-8?q?tream,_cleanup_maintai=E2=80=A6?=
Date: Thu, 22 Jun 2023 16:13:50 +0000
Message-ID: <238942.c1602951675@nixpkgs.nixlore.dev>
In-Reply-To: <238942@nixpkgs.nixlore.dev>
References: <238942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238942#issuecomment-1602951675
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: a few things. Would be cool if you could respond :)

1. What was your motivation behind removing @ivankovnatsky from `meta.maintainers`? Did you two talk in private or something?
1. To me, it feels like the fork at https://github.com/kubecolor/kubecolor should still be preferred over https://github.com/hidetatz/kubecolor. Considering the diffs between those and comparing the responsiveness and k8s-wide community involvement of each maintainer. https://github.com/kubecolor/kubecolor/compare/v0.0.20...v0.0.21 vs https://github.com/hidetatz/kubecolor/compare/v0.0.20...v0.0.25, https://github.com/hidetatz/kubecolor/issues/95
1. What made you wanting to switch back to, what you refer to as, "upstream"?
1. Please keep `meta.{homepage,changelog}` in sync.
