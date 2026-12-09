Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBE8606A698
	for <linux-rockchip@archiver.kernel.org>; Wed,  9 Dec 2026 13:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v+oRPvZv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cs61z25T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yx6UOX54U8BlBqUs+TYs2p3MgwWBxNg05ZdCMUh9ThM=; b=v+oRPvZv21H1djZmQ2xvPT6Sr0
	pCjvR7XV4q5QDlnsXPQN21wPfxWxQ+0lSUKBQTGiPtHDWZ31HmSDTWGIsqptjxQT+unb9o9NX5oqZ
	cdkSBTC744AxVlyh3d+EB8/HyK3Cji0R/iBsbrRhBoDMoPEHW2BAhmWZBDkFZdHw0pTQkors4tIGE
	YUVzSO2+1FwkUm+Utzu/egDtIncc/XxJ3Y5PhHAClV/JCZjYqMrXbtZC/ztQCYZLsjhSZbU71W/wS
	alJSJ6ZRv/Q9USHAhdgcybyN6CmJfM7z9LGxmhfnrQHq++OO2V8NCX1LjpGyN10qtOo8lNcUCIIFC
	Ni+eNasA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHx2-0000000CA9o-1b1h;
	Wed, 09 Dec 2026 13:43:20 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHwy-0000000CA7M-2826
	for linux-rockchip@lists.infradead.org;
	Wed, 09 Dec 2026 13:43:18 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso491212a12.0
        for <linux-rockchip@lists.infradead.org>; Wed, 09 Dec 2026 05:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823795; x=1797428595; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
        b=cs61z25TZOO8DNObGThfJrphC3KET1A462TXs+UAB+JBg7v/kV6NmBNmXeP6p8gjPW
         kgnb6XL8y4XIHqlRh/uy1kotFDbS0wkogVzH8+SjIx/THbYEG0kykd3tuB2IZP/S4XDD
         7ckUh9ez1DVkEElrmNTmXLypKz4+QAO5YJsSbjmmC/fIzSDctPx32Q17oGgv8ADcBLky
         gQK3lQCs3qv93AkVY6VjF0w7qxLClNBsyqlhAhMAuMvl0hF+xNUAIGkgHPbF9IIx9NAD
         xNiMY93Vw+UGjLvEYsNEF2WkX3ldgEkASuf3TYyKKEr9vuJVC8rJiPUAkTiJZ0HQNrcr
         bHDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823795; x=1797428595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
        b=nPmDMt9T8WtFBrKOkYW7w38zDnj2XT588JY2XWYCgGUwphbeL/CQlXNwKufYyD8PCP
         i1YH0EoEc/MTpiEiKTmyhZBtWX1J51IO5qZ8RrG0qwjOZZJfHQ1IBPw3HsUt1m2Yvm5m
         l2TIHYC3/M5KxYuERQVUwfE1d99gnHV3BUU4/eHgO+X9hWX019iW0+hg474H7p8aGZwC
         OHeND1uqioYF982IH//swSaDVzUPT4rFHopF9CQ425OLoBJfmoQ10F/AysXWz5nebpzK
         jsGOS2fq5vN8+8knkLo3rjaTW/RAsHode17XHQR9iZC9nHasBjPPN2NZJBFsdnNu5WHq
         Xk0w==
X-Forwarded-Encrypted: i=1; AL+hErE+62MJmg+cJ1D/W3H8m5sWt1ZRIZw3fYQE2Ct64m7pTtPSrSoZUT/ReLRJCKTLYQjwXGpp8MtiKHCkCxYMAQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEPZdAIpJgRD7iiT8RGQMpidTslVENTsP+V0x+ORMZVTSbxk0pa
	h9up67SCf6GrBsP5tsQR5cAIcTqkglL7ngQxwDtmllBM//Z+MqL9FQ9J
X-Gm-Gg: AZFdTZflEF0e5hhKe4HfbMc2CSLaC12Dux00q6KqMV2JpLF6KEN0mAArK8ujH+IGl7k
	qmSWjmOCX3FxCj04yEgc/rUe7QFSo7xE3GKnaB61XAWpPm1e8ANQ1oumIku9dPc2DHhDmXyumtD
	HZrbj1BUtOh0TDxUX9fPyHYY7uvUnEXTwQu1XzZmSlz/Py8nOex4/UyZ/EzsiAuG0liN62zZEnn
	KnSEK8pxAVzvn5EWnor2DkQDEJpe+fKkP/YOSqrhsrmk53Li0+Xmw3WEXDXMl8FQnxyZeZOV/tx
	cFfDAFg6EuLaU5ZxWFOZKiVX0BcmkktFjIArnLMYFmut0YM8evccT7OxqOWAX+jB8eGS+owULRQ
	szICl+xlrJjIXeaIY3RDGPX1AjMyzHK/CCiKV8kuGSVJv1Dxmug3U4Qs7/P2v2XlQ/MfdZ37l1h
	wjrHNMovZ9H8YDP4m9FrxbIvzny68FT+eUcmroDVSYFlPOfKpU0WgUofwzyAMt4VJ6Lla8TskNX
	KB+wYXzYCRihVTQxq90whC/slLLvr6iiPO9GhvQaPPawjR6To9RhAWYlsKHLUwaD2cDghIJFS0V
	myKmLfBkoZpn8Po+bNAuH60A3ybv9n6/eAtmQKAH0Tq2/WX9VECotRVlrsORMPBXzfHBHpYFP/H
	3J782eS/XeyzQSAmKSkJwwxTmbyaNsTaJCSHyKj/KGdM=
X-Received: by 2002:a17:90b:1a82:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b86f38735amr3308747a91.32.1796823795371;
        Wed, 09 Dec 2026 05:43:15 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:14 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 2/3] spi: Use pm_runtime_resume_and_get() to simplify error handling
Date: Wed,  9 Dec 2026 21:42:48 +0800
Message-Id: <20261209134249.28957-3-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209134249.28957-1-s921975628@gmail.com>
References: <20261209134249.28957-1-s921975628@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054316_547885_984E5974 
X-CRM114-Status: GOOD (  11.40  )
X-Spam-Score: -1.9 (-)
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

pm_runtime_resume_and_get() drops the usage counter itself when the
resume fails. Use it instead of pm_runtime_get_sync() followed by
pm_runtime_put_noidle() on the error path.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/spi/spi-rockchip-sfc.c | 12 ++++--------
 drivers/spi/spi.c              |  3 +--
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-rockchip-sfc.c b/drivers/spi/spi-rockchip-sfc.c
index decec541d47cf..67f10668e48e8 100644
--- a/drivers/spi/spi-rockchip-sfc.c
+++ b/drivers/spi/spi-rockchip-sfc.c
@@ -529,11 +529,9 @@ static int rockchip_sfc_exec_mem_op(struct spi_mem *mem, const struct spi_mem_op
 	int ret;
 	u8 cs = spi_get_chipselect(mem->spi, 0);
 
-	ret = pm_runtime_get_sync(sfc->dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(sfc->dev);
+	ret = pm_runtime_resume_and_get(sfc->dev);
+	if (ret < 0)
 		return ret;
-	}
 
 	if (unlikely(op->max_freq != sfc->speed[cs]) &&
 	    !has_acpi_companion(sfc->dev)) {
@@ -803,11 +801,9 @@ static int rockchip_sfc_resume(struct device *dev)
 
 	pinctrl_pm_select_default_state(dev);
 
-	ret = pm_runtime_get_sync(dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
 		return ret;
-	}
 
 	rockchip_sfc_init(sfc);
 
diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 439ba043bcbf7..f23f0be2b999c 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -4346,9 +4346,8 @@ static int spi_set_cs_timing(struct spi_device *spi)
 
 	if (spi->controller->set_cs_timing && !spi_get_csgpiod(spi, 0)) {
 		if (spi->controller->auto_runtime_pm) {
-			status = pm_runtime_get_sync(parent);
+			status = pm_runtime_resume_and_get(parent);
 			if (status < 0) {
-				pm_runtime_put_noidle(parent);
 				dev_err(&spi->controller->dev, "Failed to power device: %d\n",
 					status);
 				return status;
-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
