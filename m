Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A94606A683
	for <linux-rockchip@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1eDPUbyD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Uveztzxb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5GQ9PUShtr3kIgVukF+LW8RTDHUM9pk04p2MLW9Updo=; b=1eDPUbyDKlUb0QmL17s2Xs3UF8
	TuvJTV+crH5LbleKXXHgQEAte8MR2SiCohUyJxL9/FqKu8AvbMB5iV+VKQcTaoM+u2lV26BATrnQZ
	W4WtrDKHFIzPrQKdBR5FpyvmH2Q3aFPV6XiSO9vQMU4YHmOxpxZ10ooN2PNwXMsdNDt/TN50+Pbzf
	EVsAlildQ6VAb6s50cSqIyBVPze5GNlCcDlTq1WrQcE5xX+TT3B1pErbJ9cUd5teolhVtBAvop5FU
	gR87MaFkF/7l2PpkVlJx44MzmusSCUarJ+vA1qs2r7GRF5z9vcROWtYS0XJ42Eb3qxihREw7UlQQM
	JHSo5pbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2DD-00000006W3p-46w3;
	Wed, 30 Dec 2026 22:32:03 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CI-00000006Uyj-48vN
	for linux-rockchip@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:08 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2477937f8f.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 14:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669865; x=1799274665; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
        b=UveztzxbYPg7VLLg0AFdyUdP7z/HWIWJeACrGIvVkv68cIch6xfbkCgnb7mR7ouB38
         G3V/uUDKvPfhtko6L9kEKrZknuicuJhH1a/tptI/tbemCh9gElkrfchwbFskwW3MB6Xp
         DaL/RuWncDTl/qmC31pVHSp1CL8u9r6wdbDl1Anedi4N6+lp71JgMu3jYd0KQg/QfaWi
         fg/LQNGWIjSdOJz9DY6+528Id9Ct3FGFudsrmt80rk3kXGttU6I33h5lvF/CIGWbhyoH
         YtjpEpg5ZYRaCzziLolCWAXBddhX5+ijylV8vkNHzWSjVGUjP6x0ihnvCIVSxA9XoQaZ
         slqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669865; x=1799274665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
        b=Nqycb8HOER0j6kXY20Pl4rQm8XwHhKr32zl7voyAWjcvZzfqABQh9dieSI49sqbFTr
         UA+ETxFnNmBxc0Ii64uOc/GWho3aNXD60dbrgf6qreucNIFSqK6AoFS0O2JPkYW8T0xA
         VfrHaUv9CqLVH1NEFAsfJfmR4FJ+PTyD2J5DGtYT3fDyAjbXjghzU5ehyfAIG+Cb7jOA
         KmguAZBmNjY/UAMSitO6PSOryvLzTlkhNwkXVeVrEnivkEhs78RBnHHqragbylT7rYQf
         nctGXj2YY3vBTz4rcSomIL0dcWpVAhIOMixT2lWXRZeMy6hJpdkw8XulTyv7GNXahH6t
         nXtw==
X-Forwarded-Encrypted: i=1; AL+hErEOl0s2wGduAPROPuK30K+Di/VhBoGmDogKzJCgWB+zXUgi0669GXokEIkc43vqUYF7L+nPlwW9d6SWXc9XQA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFTT3Oc1CZkS2CPT7rj1HWeGzpZaujJhNyg4Nbs+rrKDAZ9rDJK
	NB+6RwdqE3Zj1Br74lhPopAthtLITz1zdWsli5W4zpfOqxTSQ5fBijzqk2ZiS6O5AUU=
X-Gm-Gg: AZFdTZfXRoLekn/GHJtavtXdV4Jyf02jnkglgzKEhmEb7iRFarXAK7dZGAuCoDZOyqd
	nAsU7iZQnnhSbqCNW3Ea7PNgsfr5fnkI2Sa//L0vPO2BgV2ASguMsWU1MUV821sWWixENj19Hwq
	g551zDLVp54k9je5nQZ/aI+51RBamO7NHyzyOfQpX4jeIRsjFAdlf60iLtl0FYwlvd7pTO2JAA2
	9ZKOgRNb3EzaoNDXUCxRpJqlYwfg+MKSx4TutT/VT8lfuI4wvkPvOvYe747mZB5MBPCsVGoKSzS
	tn5ac+pARgYYm+OEdH+UMEqZ+gNcRgFTAgPmCsvbV6ksTArS2JJNzbxHnXwWTdDYUoThhoS7PJ9
	U71PfwZUzg/elSQZk/cz8zk6w97UM4b437oy9SnLBODFianAX9//eZVyjIYx5Kc12OR+humVs4U
	iu5ojemv1qQjm3ZGFNfAKbhZzORCtN+n31ZqlJpUcKWzV5J1t6foJP4xli/riKaQcS/SgHbq2ru
	vYMlQOYxmju12Z/x5fvFklQ7WE9oIzxpSz1pkOB8BQT5mb/JYZxKRvleQOM6kDeU+OWO4e2sgWR
	u8Wy++AdizX3e+4/BAL3jwkqyvUt9ySh4Eulv7n7o9kNk1/KuF90bF3nCTt0b30BL7I41RMKaBX
	Up4w41hKnlibQNCe3
X-Received: by 2002:a05:6000:2301:b0:4f1:502c:cf73 with SMTP id ffacd0b85a97d-4f1502cd1a1mr29658584f8f.0.1798669865143;
        Wed, 30 Dec 2026 14:31:05 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7711293f8f.57.2026.12.30.14.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:04 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:42 +0100
Subject: [PATCH v2 07/15] clk: do not follow a reparented clock in
 clk_change_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-7-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2235; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=JgZG3MPIzyje/8O7AN3Nl6OAwIv8FibaowT2WTLG9F8=;
 b=kA0DAAoWrRk/eyua5RcByyZiAGs1hhmiSPBeNvTPry/qzXOnl+fIEBCHpCCOw2TqDYGXaJKnp
 oh1BAAWCgAdFiEEfAt7F+4ZKvSalyzbrRk/eyua5RcFAms1hhkACgkQrRk/eyua5RcyEAD/UB7U
 DbsAMvad8s8eLeauSd7z/vQxcRnRf7GId8OP3aEA/1HCx+/aLNDlBytwc40pF2GxLXvK/Ev21sh
 3D9n4juoO
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143107_183201_97825925 
X-CRM114-Status: GOOD (  17.63  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some providers change the topology or use the consumer API in .set_rate().
This is wrong, because the framework is walking the tree at that time.
clk_change_rate() uses a safe list walk to cope with them, as the clock it
handles may move.

The safe walk picks the next child before it handles the current one. This
breaks valid rate changes: if the next child is a mux that moves to its new
parent in the meantime, the walk follows it there and skips the remaining
children, which keep a stale rate. Pick the next child again after the
current one is handled.

This still fails if a provider makes both the current and the next child
move. The offending drivers need to be fixed. A plain list walk is enough
after that.

Fixes: 067bb1741c27 ("clk: prevent erronous parsing of children during rate change")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278502@kernel.org
Cc: <stable+noautosel@kernel.org> # not seen in real life
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index dd86e078c12e..5f1c2a8ca3dd 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2549,14 +2549,21 @@ static void clk_change_rate(struct clk_core *core)
 		(void)clk_calc_new_rates(core, core->new_rate);
 
 	/*
-	 * Use safe iteration, as change_rate can actually swap parents
-	 * for certain clock types.
+	 * Use safe iteration, as some providers change the topology or use the
+	 * consumer API in .set_rate(), and may move the current child. This is
+	 * wrong: the framework is walking the tree. Without them, a plain walk is
+	 * enough.
 	 */
 	hlist_for_each_entry_safe(child, tmp, &core->children, child_node) {
 		/* Skip children who will be reparented to another clock */
 		if (child->new_parent && child->new_parent != core)
 			continue;
+
 		clk_change_rate(child);
+
+		/* The change may have moved the next child: pick it again */
+		if (child->parent == core)
+			tmp = child->child_node.next;
 	}
 
 	/* handle the new child who might not be in core->children yet */

-- 
2.53.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
