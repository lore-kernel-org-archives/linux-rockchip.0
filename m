Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5D1606A68F
	for <linux-rockchip@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZk94Erq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1CRpw17
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JlloVTQ07fDa7uT7tCJm1vlJE5DJUPy7YgIY4ANDebU=; b=rZk94ErqaXAcAqmGjloo3xhbD7
	zsOH2SzTdjggZsHrC6BqLZQxY+jS0mxjGxNL7UTW1m+HYDWi8IDTv20U4vgMfExanuKQ3EpR/dbTl
	uqbE09iwZMPQX9we+zuqyLIiDq9ZilWwUbBk8WxgnQR5UlSV1KnnudKEqBQaKrz73zQwG1ZptCyL+
	N0qbimtVXeKHAyPiyXwwaoceCs2NrH0fzloxjI2cS+QijeKu8rVdTuGKMNURfRmEKfhw+hxKQib77
	T8BNZBnZHCkonIPunGMY1cvOQaliZT10lbQunPx5wYVzaELHhhBuSwKuEGa9pLzxWOotNDAvX395s
	PNXZCBpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cy-00000007Lif-0hqA;
	Mon, 14 Dec 2026 11:27:08 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cs-00000007LdB-0SYu
	for linux-rockchip@lists.infradead.org;
	Mon, 14 Dec 2026 11:27:03 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1692023b3a.1
        for <linux-rockchip@lists.infradead.org>; Mon, 14 Dec 2026 03:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247621; x=1797852421; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GF951xTPH6rhn/zWaWXb7RdOYW4l9RLkacg4/gDBZIE=;
        b=z1CRpw17qexUaOjlfaiuwP4DGxwgYzevxSCzATVnSjrpAsNouUUzTAxsLer+T3SWxa
         Rbw3ISESHF9M/9Vfj/1guy6qHYaEnX0Ut7LAcDrzgvE58/PO3rQxe3Mx8yjLgaX38UYE
         0HIUrs/C2rZeCXquSU8rWuBSrPNsqrKL6FScLYEXQ6VvdeT79FxCfUBLF8a8w2LyJU0q
         PznO0BSJbY3fjSV6xhs8IkdtlW+Np9LmQsB2kU6sQ7FMGSp+HI7ernm8mQbc52iZ2cW5
         MJddGpxE0n1AcDaswxltKo3BTnY9PsbPJhxVLtjnkpryWS4pcDQzg399Cx+oO2gb3nTN
         5gtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247621; x=1797852421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GF951xTPH6rhn/zWaWXb7RdOYW4l9RLkacg4/gDBZIE=;
        b=fnFYXmBffX7D4MpWKM0psDEt1S8vWZrOWDLTNKY2eSST4kk5X19z+b1OjaYNl/kxSw
         aGHY3lqRtuCV0gIaQTj2IioJVOLS5M9mzp8dBwQ+7tjHpeAR6dtoHJkyJQZbiTrY6sq+
         cAthY647PIUXM+Tu6XNKqSp52DoRVWWLNNCdn9ZzfLOL+GmSzvMBLoVgC4q19bYniqVq
         A3b8clxbzZ1yNFWL0L0neswnBwyONVgm8tNTXDVZ5oGXZ5w071yqK+Ij6wssYXVgZ5nV
         bq9P1ctJPWQjWJIny/bOktYyycArYaTuVTHe+1eJpt8jHHe72p1SpGh0h6InHNE0MLt+
         4OLQ==
X-Forwarded-Encrypted: i=1; AL+hErGu55iCtTjDCaK2xSf2Y2W9MEiXopt1wmVQxgaQsMQRJ9t5HPi0IqJQfYD9RH8Drc6DdNoHdZFAPt0RSw5+Bw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGf5tJuhdT1bUkrLkI5RFSQtTnKmI70kGSRu1fM103O5Gzdf1LZ
	SzvUnC8yv+7za4H+65EpmkF4rDNR/SAfPFxleEMgWosLz0qKcTgx37OL
X-Gm-Gg: AZFdTZeDtZgUNgA8hAUnFuFQLsnq3ETnM9AfIEhRrGK4rJl00E9slFbB/+V1H/4zYxl
	/rtxZqj/gokPJr2ohk3GTTblVjD21qZw3Y2hxfjZrdtCFnrf2/75fxy41zW3bxgntPetPRWXoVr
	QsajWsN2a4SvLWvFijau+NsAHTjtMXesW2X1h9svqz+PwU1ob1mCVmTYGng+6TYTEa9kqAHo5fU
	Zcr186S0V73lLdfYu5T1PdSCUIU356Tw0xQnBXr/XMtPG6P5eQgARwaeK5SwmG+d7aqxvnop3Gq
	4vyxZCqzAcauT15LFXIoNaBbxhQHN1bLCBcEmutxJqilq6qe3J/21qMvqX/EoANGQH6tqvTPRKD
	8VuQ+KZC/pMQHqlTN29Svn64QkwhcjCEB9Ln3pGzXCzLn/6FZsbDrnk7j5sP4n2v3szBPrR5sEH
	iFywZRJDRdAG/GfO6ZVrNCtxpGS3AajjeY2XeTwDZO+nSH28fo1desQZMV+yK/Ny3HPKJxnWHnT
	XBHzyUygR4fB5CHxJz0gjpCDZyKyzybP+xVZ0azF6rSL0cZrTMQAl56T276KCf4wJh+GVJy1lPN
	RpRwgiuvbkaSHSepJqWlZeqv2eHLoWXoR/4dX0ai5pNAMVfFSaQbo19U4lsVCUqGiBGwHWDXuOZ
	cPtM20rSlsYy+UFW82An/TnMEjXFhc2XlxKxGG3hzeHkv
X-Received: by 2002:a05:6a00:ba02:b0:8e0:bb65:66fc with SMTP id d2e1a72fcca58-8e981d21482mr4458827b3a.4.1797247621051;
        Mon, 14 Dec 2026 03:27:01 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:00 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ handlers
Date: Mon, 14 Dec 2026 18:26:38 +0700
Message-ID: <20261214112640.532744-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214112640.532744-1-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032702_189201_60CDD4AD 
X-CRM114-Status: GOOD (  11.11  )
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

From: bui duc phuc <phucduc.bui@gmail.com>

The SAI IRQ are shared, so the handlers may run while the device
is runtime suspended, when the regmap is cache-only.

Take a runtime PM reference with pm_runtime_get_if_active() in
handler and return IRQ_NONE if the device is not active. This also
prevents the device from suspending while a handler is running.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_sai.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 866b68cc706c..d3f7ecb4ed92 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1353,6 +1353,11 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 	struct rk_sai_dev *sai = (struct rk_sai_dev *)devid;
 	struct snd_pcm_substream *substream;
 	u32 val;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(sai->dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(sai->regmap, SAI_INTSR, &val);
 	if (val & SAI_INTSR_TXUI_ACT) {
@@ -1397,6 +1402,9 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 				   SAI_INTCR_FSLOST(0));
 	}
 
+	if (pm_ret > 0)
+		pm_runtime_put(sai->dev);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
