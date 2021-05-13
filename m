From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mindforger: remove use of deprecated QtWebKit
Date: Thu, 13 May 2021 19:45:27 +0000
Message-ID: <122476.c840790689@nixpkgs.nixlore.dev>
In-Reply-To: <122476@nixpkgs.nixlore.dev>
References: <122476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122476#issuecomment-840790689
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cyplo The preferred way is to first have the patch upstream and then pull it down using `fetchpatch` in the expression. I agree with your response to the formatting comments.
