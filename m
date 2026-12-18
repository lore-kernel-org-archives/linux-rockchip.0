Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CA9606A32E
	for <linux-rockchip@archiver.kernel.org>; Fri, 18 Dec 2026 19:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VDMPLIfg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mqnMzcBs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e5AqAq9s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ux9MltGj3wtUVKPkTjlwjyN4VHEuozYe4Fdw+7ESzT0=; b=VDMPLIfglT10U+C/IpoSgGQ/vC
	P+fNDFeIbczErJHbizfRh8TnbdaCByRMtR6wqG5bRPkWBR7Vn8Enh+VdqDZPgjRe5R07YHSL/qugd
	4RaN2JNTLeS4yF+TD9Sr2MPy/gKgHFPgFCjceodA3u9iEQEJIRkwPhxKnRqGEtxtvlgMk8OtijARl
	g+b6BIBkUeht088GtUx28XZmMaqE4k4VgbYiLznoF63NoVlVRa9QaKJshfzHnoYh1RNDTb/6I3ykX
	80p+hZXB1k1f6gsdu0bwxgWD2X+reBeZ4ANDJogC6Oq9OoTKZ8yJs/Sj6Uqqa/JQqvRXpXr5tha06
	hiUFdtNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedH8-00000003TXP-3dpP;
	Fri, 18 Dec 2026 19:05:54 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGk-00000003TDT-3jtV
	for linux-rockchip@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=; b=mqnMzcBsmXmVOzx7SMXmZVyYAg
	unbyIbzRfciQgvEsaSJYFs8lTN3nFJEVgzWVMvj+YZ7VVxT0pvS98H7/oQCC/LHRkCXey0vMZiYOX
	ViBY2s49TWg0A1DRlsFyoBxaqx4UrlyFJY02p6kkL94+f/3x7XUD+b77qWy/7TrpjyiVMwHEHXtZK
	XMPCRP4KLoK/+XcmNQ3UlN06/589vKry4georNjFQMDYL8StAimIzA6vO/UDXTqJvTmIx8wDn0idq
	sMbBtX+B3r6DVtn4o+XbqPlssHk2PtZLvJhciODxVtyCR+AtkOPGdKaPSEtfy2/SqtZKMpGK8JzXn
	BSh6l+/A==;
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGh-00000008wD7-2Jk0
	for linux-rockchip@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:29 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso19836545e9.0
        for <linux-rockchip@lists.infradead.org>; Fri, 18 Dec 2026 11:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620726; x=1798225526; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
        b=e5AqAq9sf+KPUvQj6v2kPShkCqkv4+1if9+QZ8dZX2VYFVXXHPXIawswaS2G6csY/T
         SfYQbs7x0DiW9FhtfFdGFs0Pub5sLEjtYppnGPHUyZUqMRGX9FPTjyqo0WU98Unmu7qU
         u3WZ2hy6kZttV4v5yVZQj1nwoFuHqUWMgrJqAOeS1RwmO+ub6mvPn7W3FWkEb6GDJun9
         0UNrSQN13fbUIymbK8SHRA/eG1di6I0K36DcSug3bHqIfhIYHm87Jqdg28xSw6khJGlO
         ALm/rnjRbR8sRlVcVE4AcFNStKqLM16oG4j01yQeTQBophiEsYBJ5DoOrRTJHIZfTC7V
         /1mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620726; x=1798225526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
        b=IQzv57YoV+yD4CgKKwzFPNSUFRPmdEyaRbcnDn+4HjX5aephOWeN52Wap42AaW0to7
         pGQgoX2YQHBUFMKjwHZ9O4jkCF7gC3Tch1IdCeTn34w54Go3XFOv+LMhjJgWqHyCearX
         SIuV7+jRM1QVIs+fgWQqe854j/k/ILzbOBkviFUfUp3HjXf+sqaCt4yUO6RX7/So9CpU
         EE6LXDItp3MTpWySD9KwpNe4QV21XjeYVRVISwgTOfSFzYcyN/xvJLjHp+xTAK0pUYvn
         CqFQICw4xbQCtqAtgErLP33D1EQ/fjFh/ccUphNU2RKHatHbiEJVqLfpzeKsOkODAZZG
         BCcQ==
X-Forwarded-Encrypted: i=1; AL+hErE821H1ako6NOtLcbBHdUFo5fb2b7GwPQrJa7DTxuk/4+b/DqPgfCLHKXLZHAuNxeiA4TAUrvEHOkm0UPGDQQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGx1E90HI3/ajsrEhstFhJpJ190HyKFCBCRhAWZ8qWaQglKyPJZ
	YUMgaqaq15Cahdxgj7+yi6vOITgcfUFcB6b6hM8niWFOSBHapXu997h4sDz4Fi/uHnc=
X-Gm-Gg: AZFdTZfdtnJh9V1XO4shBRY+iGDiSTflalnAleoE8MWqcEPVwIVAb/6PKui3n0cDhyh
	mdtWZrUReKR8B25eSAcKORvmUUj/pw+aZRuW/4pVXph5EE2BotB1dlGFGorymAoltlYqBQvb+ud
	wn+UFpK4veWsQ9UDrRcHJPefbjiCT/zgegQQQOmmbqwjRjfqztsfAj8k2ANNFqhoXaAKM2OvRCz
	7WQ0Aj+RfRXJyFbPb4b6UvaSP12rdHOmMvj8L80Hr99NdeQNAih2aYvXA+gAE/7ipc+8KIOFB0t
	wFfljcfhBvQrIsh77kJaO6ZGjG59OrchEmybzQ89IMJsZd0XZFG77vAVQkUDNqQkp1rvfcTeO8p
	werM/HlMt0Gh1OT06dl29H1dYZOlioLiuEYDAsA8N1Eidn7w4b7INNH9fDVsKx2+2kx6U6lE0yg
	yIr7OAtKd272SQi4Zi29Rc8d3+0WtR6GJvt4mgxPi2e0L2VhgIA0R4EwrMWjTS8HlPu8hBbFqTY
	h43YOFMFPfug3n2h8AaxAgyuhOgOGCBv9pJZ363UtcvEEKkcDl8STzC1qImezArlk+swU6MjICc
	FvBGBSINl+oFYSADijbQlT4uO+xwZmuGuCcn5QXDieQnTjb4yCMw9m3/kAcY40flbVu7Iw==
X-Received: by 2002:a05:600c:848a:b0:4bd:98bf:d9b3 with SMTP id 5b1f17b1804b1-4bd9e0de1f4mr130433015e9.26.1797620726220;
        Fri, 18 Dec 2026 11:05:26 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm23333705f8f.4.2026.12.18.11.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:25 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:11 +0100
Subject: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4382; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=GLfAZTb38Fl03kH0HBPXL6fISfuH/aol06PY7SXsDqE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza/SeBjaJH6tlue23zy7t7Xu6ZmV68o9vu8OUgu5I
 PFVNHRTRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACYS/oGR4eg7ucSvc9RVyq74
 dCxf/zLdSOh6qdDbmVff/r6jG7WhNpGR4contg1TAuo0GArStZ0+HSttmt98Z89hY95NnXyLAkV
 +cgEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190527_596119_57EE11F7 
X-CRM114-Status: GOOD (  19.62  )
X-Spam-Score: -0.2 (/)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The protection of a clock also applies to all the clocks above it.
clk_hw_reparent() and orphan adoption can move a protected clock. When
this occurs, the protection stays on the old parents and the new parents
do not get it:

- The new parent can change its rate while the clock is protected.
- The old parents stay locked.
- When the clock releases the protection, the framework gives the
  warning "already unprotected" for the new parent, or removes a
  protection that another clock has on it.

clk_set_parent() and clk_set_rate() do not move a protected clock.

Move the protection in clk_reparent(): take it on the new parent and
release it on the old parent.

Fixes: e55a839a7a1c ("clk: add clock protection mechanism to clk core")
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  6 ++++++
 drivers/clk/clk_test.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 816a1d4dac6f..e33f99c29f9b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2140,6 +2140,12 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 {
 	bool was_orphan = core->orphan;
 
+	/* The protection on the clock moves with it to the new parent */
+	if (clk_core_rate_is_protected(core)) {
+		clk_core_rate_protect(new_parent);
+		clk_core_rate_unprotect(core->parent);
+	}
+
 	hlist_del(&core->child_node);
 
 	if (new_parent) {
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 26fe5ab4a876..d31ab87a5147 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1613,6 +1613,63 @@ static struct kunit_suite clk_pass_through_test_suite = {
 	.test_cases = clk_pass_through_test_cases,
 };
 
+/*
+ * Test that the protection of an orphan follows it to the parent it finds:
+ * once registered, that parent cannot change rate, and releasing the
+ * protection releases it on the parent too.
+ */
+static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx;
+	struct clk *clk, *parent;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	/* The clock is an orphan: its parent is not registered */
+	ctx->hw.init = CLK_HW_INIT("test-clk", "parent-clk", &empty_clk_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Protect the rate of the orphan */
+	clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	ret = clk_rate_exclusive_get(clk);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Register the parent. The orphan moves below it. */
+	ctx->parent_ctx.rate = DUMMY_CLOCK_RATE_1;
+	ctx->parent_ctx.hw.init =
+		CLK_HW_INIT_NO_PARENT("parent-clk", &clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The protection applies to the parent: its rate cannot change */
+	parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), -EBUSY);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+
+	/* Without the protection, the rate of the parent can change */
+	clk_rate_exclusive_put(clk);
+
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), 0);
+}
+
+static struct kunit_case clk_protect_reparent_test_cases[] = {
+	KUNIT_CASE(clk_protect_reparent_test_orphan_adopted),
+	{}
+};
+
+/*
+ * Test suite for the protection of a clock moving to another parent.
+ */
+static struct kunit_suite clk_protect_reparent_test_suite = {
+	.name = "clk-protect-reparent-test",
+	.test_cases = clk_protect_reparent_test_cases,
+};
+
 /*
  * Test that clk_set_rate_range won't return an error for a valid range
  * and that it will make sure the rate of the clock is within the
@@ -4120,6 +4177,7 @@ kunit_test_suites(
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,
 	&clk_pass_through_test_suite,
+	&clk_protect_reparent_test_suite,
 	&clk_range_test_suite,
 	&clk_range_maximize_test_suite,
 	&clk_range_minimize_test_suite,

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
