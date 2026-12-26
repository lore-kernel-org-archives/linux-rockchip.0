Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20CA606A31A
	for <linux-rockchip@archiver.kernel.org>; Sat, 26 Dec 2026 01:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i8zQ1viq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQll6elX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z97QTvs3pRVxzmb/fvJY8XkegkSDclRc+VKG0hSaNnk=; b=i8zQ1viqGqMUfLBzfr2WLm94TD
	BFc6G/Pg1gHqTdgWcysfC1cq5j9PyXPBHtU0B/C2T8NwznXgdffx7Y21eTD+DLCMNABbWl6xZwVcZ
	mFToLPm6doY2JQEOU2rkRx2LIgYor/x7zsvRyyzKZT1yYrPT26zdILrf0e6HxoChO2TqmNLFBAAb7
	bsBB10JmyYhJPlU3//r06UrKYJe6YOqdku6I0r/jq80peXBuo3hE7I/xx+RzwQFJCPn2Xu19Pvd26
	oT/RguLth9EqIV7b7TvN3wi4tpBIGzwPXDcgUyk7xCCPHNIq+K3IarugONJRybYWvg0ftXsEsPSxA
	KGuYsuaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwZ-0000000GuQ3-0Mg5;
	Sat, 26 Dec 2026 01:51:35 +0000
Received: from mail-dy2-x00.google.com ([2607:f8b0:4864:36::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwQ-0000000GuMx-1JfW
	for linux-rockchip@lists.infradead.org;
	Sat, 26 Dec 2026 01:51:29 +0000
Received: by mail-dy2-x00.google.com with SMTP id 5a478bee46e88-327b1d5824fso2944102eec.1
        for <linux-rockchip@lists.infradead.org>; Fri, 25 Dec 2026 17:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798249885; x=1798854685; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmDEHkvqE1PSzHFZe5CcndrX3y0opmYCCKs9ZgsXXEo=;
        b=YQll6elXDF8WbunvJI3jngQcg/bRInvuOkLiEHxVqIj/OXcAeUJevemNojMb7W2h3b
         ggSteMFwqq5qZQo617dwaSg8+PwWOMsC5Pzz15XztdYG4atSZtR9M5u9HprRnS5QGIMC
         fc0tnz5AKxa+u+9XnUfDy2JbXmEehLy7J2tY4sUqVSmrQ5dLbC9lYkylrKx6Svreo1by
         Cyi8XQN602REKTG6c+tJrtfSNEq0L5Z+IJvPYzWz/8jlKampi35iK+kV5Xrzpx8TEndZ
         mT8b1nJuBxkZzhaqy/fINZPzmm0YU5e+COw3Dr1S+3xCvXMU6h7NPXmJovHGkuwsaEGj
         4fRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798249885; x=1798854685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmDEHkvqE1PSzHFZe5CcndrX3y0opmYCCKs9ZgsXXEo=;
        b=BXKLBTQFYu6K9b4XhoAIDkufs5FFgZx5wrZY5JrEGhRNgY0PnFw1BRbuX7FZI/2GE5
         Bh+DoyIvjgnDc6N+dskY0tEi3IgD5F0pQYkMT+urOg8KwJItacCWCUVg6XsLfVGbrA18
         j1VkKXCpVlwcQrhWNp8kJUVq8NWiJE9uSra7NFLbR9nUVUIC7VKbg5fcDp9DcK2rdYlm
         qbGyQoNoO0aQpnVikOF0zW490B3NbgE6k3refDOtlnkid1GGuzRiY1U1XO6ZA5iocCX1
         Yb6UWpGuLH2iYwf64R/tuAG0n0Aat8kglM5Gjk7/+C37I6tuGz1z/DX+ld3W6HzAy033
         s/SQ==
X-Forwarded-Encrypted: i=1; AL+hErFhCGVjqKZXIzHmWTgYTByzdZoZDeE0SqO2K5B9vWW8S8VwuxKTcfco6OwRSZl/My2CNS1r/Fa6mWLa78Zj4Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFrpfAwDCF4KNGNf51u6cPJj6gHBFBWupTxNDTHcVdVC9DJVJsS
	lWO9dQjz9ggB6QcGbzzwGiEZIt03908uoPmiM2zyx1p5A7ys4oOBH48+
X-Gm-Gg: AZFdTZey6JiyMnYucc0CeSKnbFA7QdW6oMYuRjG0aeKYCiwqQrw8kNaV82OyaQEpZl9
	WxUWfyvjYolX0942TyQJ5FHKre1e+RMIuQnkzBC/g+qgFfbXN1WhNBgUoP38KiRUETH6JjgSD9U
	0PlBz6IxPJB3Brb7x+qnOnI//Kcn78ww4GCtqoiWKX8fs6fUnEnxvUsnuSLDWyqC4ORJArcnppg
	pMuK4ialFXaWmecnPum5ktGKDqDSl3fvlN5zlCpm6wMFxDhYj/9gg3dD0ftyPx1EqonoFJhBY+8
	eXO4Vw73Xe31Nh9z3yt07VqDLNnHhLkm05QlRAlndm4tHM6LOcrMweV6Lt+l/cS9XeuCJ/1wsg6
	+R24Ukz5akjGG4LvHDZYqHuvZuhWY2xfCJYCxTE0+zyDGBZ1zz6ab71NyZDEIe4YAM4Le98DUdg
	tMEy32/4ttfDEZr4Dq6jkJJuxw0XPuyoVa72U90NkoHTdVG6is7JdVuqm8NDVmPZ7lEpe7Ka1UP
	Tu5GaVsJ1MuAY3eejNqB42vU0Dr2Zg9+mJAKvBaK9tc67YB5HKuouoQcv+9LeS6X9EAhAz7X+iG
	WL3jQmDRY6XoPpOvEn20ll2YEU87ZOknI3SmEjaVzo2w8QaEJ8Y+q2E50Ek16mvZbr6TqPEvBmr
	L
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr21192994eec.2.1798249885076;
        Fri, 25 Dec 2026 17:51:25 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm24112674eec.12.2026.12.25.17.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:51:24 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	florian.bezdeka@siemens.com,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH net 2/3] net: pcs: xpcs: fall back to VSMMD 1 for PMA ID
Date: Sat, 26 Dec 2026 09:51:09 +0800
Message-ID: <20261226015110.3693417-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226015110.3693417-1-coiaprant@gmail.com>
References: <20261226015110.3693417-1-coiaprant@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_175127_575329_9561E0BA 
X-CRM114-Status: GOOD (  21.24  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMA/PMD ID is read from MMD 1 device ID registers (MDIO_DEVID1/2).
Some integrations do not implement the standard PMA/PMD MMD at all, and
instead expose the same ID in the Vendor-Specific MMD 1 (MDIO_MMD_VEND1)
at DW_SR_VSMMD_PMA_ID1/2.  This is the standard DWC XPCS layout: Intel's
DWC XPCS documentation, Rockchip's RK3568 TRM and NXP's SJA1105/SJA1110
XPCS register maps all put the PMA ID in VSMMD 1 reg 0/1, with the OUI
in bits 31:16 and 15:10 -- identical to the standard PMAPMD DEVID1/2
layout.

The Rockchip RK3568 glue driver models its vendor register bank as
MDIO_MMD_PMAPMD and remaps standard PMAPMD accesses onto it.  When
xpcs_read_ids() reads MDIO_DEVID1/2 (reg 2/3) from that remapped bank,
it lands on VSMMD_DEV_ID1/2 rather than the PMA ID registers at reg
0/1 -- the wrong registers, off by two.  The standard PMAPMD on RK3568
is not wired up, so there is nothing valid at reg 2/3 in the first
place.

Fix this properly: keep the standard PMAPMD path as-is, and add the
same fallback the PCS ID read already has.  If the standard PMAPMD
reads back 0x00000000 or 0xffffffff, retry from MDIO_MMD_VEND1 at
DW_SR_VSMMD_PMA_ID1/2.  The fallback condition uses the assembled
32-bit ID, matching the PCS path: it triggers when both DEVID1 and
DEVID2 read as 0x0000 or both as 0xffff.  A single register reading
0xffff with the other returning a valid value is left alone.

Existing XPCS users are unaffected, because none of them enter the
fallback:

 - Intel mGbE (dwmac-intel) reads a valid PMA ID from the standard
   PMAPMD.
 - Wangxun TXGBE reads its OUI from the standard PMAPMD and matches it
   against DW_OUI_WX; it never reaches the fallback.
 - Meta FBNIC reads its PMA ID (MP_FBNIC_XPCS_PMA_100G_ID) from the
   standard PMAPMD.
 - NXP SJA1105/SJA1110 pre-initializes info.pma via platform data, so
   the final assignment is skipped regardless.

Only RK3568, whose standard PMAPMD is not wired up, enters the
fallback.  Its VSMMD_PMA_ID registers reset to 0x0000, so the resulting
xpcs->info.pma is 0 -- no quirk in pcs-xpcs.c matches it, so behavior
on RK3568 is unchanged.  The wrong-register read introduced by the
glue driver's fake PMAPMD mapping is gone, and the core now follows the
DWC XPCS spec for PMA ID fallback.

Even if some future integration has garbage in the VSMMD_PMA_ID
registers and enters the fallback, the chance of that garbage colliding
with one of the two PMA ID quirks in pcs-xpcs.c (WX_TXGBE_XPCS_PMA_10G_ID
or MP_FBNIC_XPCS_PMA_100G_ID) is negligible.

Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 drivers/net/pcs/pcs-xpcs-rk.c | 10 +++++-----
 drivers/net/pcs/pcs-xpcs.c    | 22 +++++++++++++++++++++-
 drivers/net/pcs/pcs-xpcs.h    |  7 +++++++
 3 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs-rk.c b/drivers/net/pcs/pcs-xpcs-rk.c
index e0057545329a..fe6aee5b6382 100644
--- a/drivers/net/pcs/pcs-xpcs-rk.c
+++ b/drivers/net/pcs/pcs-xpcs-rk.c
@@ -84,7 +84,7 @@ static int xpcs_rk_write_reg(struct dw_xpcs_rk *pxpcs, int dev, int reg, u16 val
 #define ROCKCHIP_MMD_MII1	2
 #define ROCKCHIP_MMD_MII2	3
 #define ROCKCHIP_MMD_MII3	4
-#define ROCKCHIP_MMD_PMAPMD	6
+#define ROCKCHIP_MMD_VEND1	6
 #define ROCKCHIP_MMD_MII	7
 
 static bool xpcs_rk_mdio_addr_validate(int addr)
@@ -95,8 +95,8 @@ static bool xpcs_rk_mdio_addr_validate(int addr)
 static int xpcs_rk_mdio_read_remapping(int addr, int dev)
 {
 	switch (dev) {
-	case MDIO_MMD_PMAPMD:
-		return ROCKCHIP_MMD_PMAPMD;
+	case MDIO_MMD_VEND1:
+		return ROCKCHIP_MMD_VEND1;
 	case MDIO_MMD_VEND2:
 		break;
 	default:
@@ -124,8 +124,8 @@ static int xpcs_rk_mdio_read_remapping(int addr, int dev)
 static int xpcs_rk_mdio_write_remapping(int addr, int dev, int reg)
 {
 	switch (dev) {
-	case MDIO_MMD_PMAPMD:
-		return ROCKCHIP_MMD_PMAPMD;
+	case MDIO_MMD_VEND1:
+		return ROCKCHIP_MMD_VEND1;
 	case MDIO_MMD_VEND2:
 		break;
 	default:
diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index a1f7817b571a..2e40d0fb3fe0 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -1376,10 +1376,30 @@ static int xpcs_read_ids(struct dw_xpcs *xpcs)
 	if (ret < 0)
 		return ret;
 
+	id |= ret;
+
+	/* If Device IDs are all zeros or ones, then PMA/PMD is not
+	 * implemented in the standard MMD.  Fall back to Vendor MMD 1,
+	 * which has the same PMA ID register layout.
+	 */
+	if (!id || id == 0xffffffff) {
+		ret = xpcs_read(xpcs, MDIO_MMD_VEND1, DW_SR_VSMMD_PMA_ID1);
+		if (ret < 0)
+			return ret;
+
+		id = ret << 16;
+
+		ret = xpcs_read(xpcs, MDIO_MMD_VEND1, DW_SR_VSMMD_PMA_ID2);
+		if (ret < 0)
+			return ret;
+
+		id |= ret;
+	}
+
 	/* For now we only record the OUI for the PMAPMD, we may want to
 	 * add the model number at some point in the future.
 	 */
-	id |= ret & MDIO_DEVID2_OUI;
+	id &= DW_PMA_ID_OUI;
 
 	/* Set the PMA ID if it hasn't been pre-initialized */
 	if (xpcs->info.pma == DW_XPCS_PMA_ID_NATIVE)
diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
index 929fa238445e..36351c0ea9c6 100644
--- a/drivers/net/pcs/pcs-xpcs.h
+++ b/drivers/net/pcs/pcs-xpcs.h
@@ -24,6 +24,13 @@
 #define DW_PSEQ_ST			GENMASK(4, 2)
 #define DW_PSEQ_ST_GOOD			FIELD_PREP(GENMASK(4, 2), 0x4)
 
+/* SR_VSMMD */
+#define DW_SR_VSMMD_PMA_ID1		MDIO_CTRL1
+#define DW_SR_VSMMD_PMA_ID2		MDIO_STAT1
+
+/* PMA Identifier */
+#define DW_PMA_ID_OUI			0xfffffc00	/* OUI Portion of PMA ID */
+
 /* SR_MII */
 #define DW_USXGMII_FULL			BIT(8)
 #define DW_USXGMII_SS_MASK		(BIT(13) | BIT(6) | BIT(5))
-- 
2.47.3


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
