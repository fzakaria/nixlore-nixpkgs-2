From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add pandocomatic
Date: Thu, 17 Mar 2022 08:03:56 +0000
Message-ID: <164545.patch.09d3e4836c8a@nixpkgs.nixlore.dev>
In-Reply-To: <164545@nixpkgs.nixlore.dev>
References: <164545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164545/commits/09d3e4836c8ab6215236e30198e9f8d4388d0205
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/Gemfile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index ca8e09704a11..0b886ee1b142 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -93,6 +93,7 @@ source 'https://rubygems.org' do
   gem 'nokogiri'
   gem 'opus-ruby'
   gem 'ovirt-engine-sdk'
+  gem 'pandocomatic'
   gem 'pango'
   gem 'patron'
   gem 'pcaprub'
