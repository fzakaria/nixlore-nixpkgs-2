From: "marcenuc" <marcenuc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_firefox:_spring_cleaning_=F0=9F=A6=8A?=
Date: Thu, 31 Mar 2022 09:07:48 +0000
Message-ID: <165161.c1084299694@nixpkgs.nixlore.dev>
In-Reply-To: <165161@nixpkgs.nixlore.dev>
References: <165161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165161#issuecomment-1084299694
X-GitHub-Login: marcenuc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The help I was asking for is about how to reduce the maintenance burden of the overlay by:
 * avoiding the complex logic needed to support different versions of the Firefox package
 * avoiding the need for change in the future.

I'm asking this because it's the second time the nightly overlay breaks because of a change in an attribute name in a few months. So I would like to know if this is unavoidable or not.
