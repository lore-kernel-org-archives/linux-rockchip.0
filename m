Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF5A606A31F
	for <linux-rockchip@archiver.kernel.org>; Thu, 31 Dec 2026 03:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JK3r2/UE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhNIySuV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GKW5XVQn2taUgxbTeX/GejswnAhrrP2MRAhMlXPosAs=; b=JK3r2/UEawn6hBqLGF7vKtaFAM
	wX7C+uI0L7cJYNxL/B6bHiBvJQ5Vezqy2hvjqT31HlU27gmQHCokEXcwg3ldFPCCEcuLdqpNnoFS3
	VzbbYbEtXzFxktq4o2vdXB2Gzkhrmh+a5gCPN/ILMrmPaFXDz6Ecj7J5mwpQWgOL/XZQu4d7WiUrx
	wqa5GrcO5xlH+XDC4CoZFEe1EW3uErG5RcVkM+9QdhJvU5EwUyeV5IXeqr7KVb/rZbc5Um6+YFPCT
	tFBDKkqVWldeetSu3NTUFj3Q5DMHBuQsmgxolUP3YFVYgLUAH1Zj3Sj6zSXK2NOxkFvgXeVdpbwsp
	3gIiLdyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gP-00000006obm-38x3;
	Thu, 31 Dec 2026 03:18:29 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gN-00000006oaO-0GBS
	for linux-rockchip@lists.infradead.org;
	Thu, 31 Dec 2026 03:18:28 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3265039a12.0
        for <linux-rockchip@lists.infradead.org>; Wed, 30 Dec 2026 19:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687106; x=1799291906; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
        b=AhNIySuVd0mXnuRh+SocjY0C6isPo1WsAptav7BXtDYkYxY4LpRzwgPSEZVU9NRjkw
         tL1+GhvgSiLEqJAdQTfe7jfx6a6d3PUYJN9ojHFxHHN5Cyk/oRllSsn+cKbu8aMHa7vj
         ++HcXge2ojNVm/DORIwZc2K3mXVilh93G+NmfNt5cwQouq3IkE5DOpkNQPu1AOtXc5KJ
         rdtVViypz6k2YPPpqe+WV1NlBgFQA1mEJbcI3of3yQ+NkS6FhuTceVBzXQ7qeG6kW97H
         e9Sb+PWQ9RKicRJqPOVOEcesg8F1YWBFGA7uKSjO/NMCPUCumu3gxs22RYPpmFM5Suvv
         ymUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687106; x=1799291906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
        b=X6QgZPp2TZ273ZwGgYvRdFIQxlIktpSB5Z5iTJ6S+KERrV8l2jVnHLcdB/QEvECkG6
         T7SZlSochhm5SxM3a4zqc9JlRtxzcjk20MdaQbqvNMUONHVs28HTy5k1R1/t8i8ekpM1
         kWf90IssK9+QMierN8BC62e3ObFUylZgXEbB7/Eh/FBZ5fDGbWgyP/imqWXvUovqPK70
         MrGRbMbVthtzu4m968MmpwZbVfX0mlDiYvr0z5dIfCXy1xFAVzZdqALH8Xr+ucw73cZB
         2sKCooGNX84ONGJ1Z/I6QpJL8HQv/u280/sae1CJcJU7dXMhDuwD5LxmfEKTVw3O5F4r
         niOw==
X-Forwarded-Encrypted: i=1; AL+hErFn9HYc6f2Qabzh8klhi+Bypy7FF7CYm5sfUilenxJdShFPcO9m8/JxhiLrSdCHFle16OEIUpJW83sM7hknlg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEh1SFVTcL3sHR7tQLjB1l4KPzd/QtD6Qt0EugkR6RBUaKXFkKi
	WV+8ddADF1G6cPG0Y7aTVtFZNNK3iCeTGfSO2Rm3ugW4Ny+jMVkILuck
X-Gm-Gg: AZFdTZfHdXbPnkzNnqg4w4cvat0UYkARA2ygSw+WbGY9zkw2v0YQSlsGVBEq+9Lrg3V
	VgpEAMj3fIF053iD0ltcaX+RNNYQfmTIaRz7627lk3j4HY0H9CizoAHZZey3jv0sntshP4IBxz5
	14wdmB6Qsgq7Sl0aLRimMTqXvU43l9DHA0wLf1KWH0wajpeyXRVn0zClR7H56VylB0Y7OD8gcYm
	YfApTN9TtHfeKS8iYcnwRyKht24Q4+hJ3eySufvXvideNVXCcZrSdDSrVSKPvwgnyFwwfBYC9lY
	3gUZqROX9S5VO6vbK+v/zJpB0HbNTvh+RzG8mA8XuNCoQMZqea/lq8frNscSqNyPIlINsCPAxU1
	u1PicOxXqsZe/ArG/FCaknsTKnWM2NWaxAV0OY+KFAdDJ2vFlTJqOr3KZo3R329NliGFRbDgeba
	9HvIpOwUzdnzb7zaU4llF73MLivHaYh6x6VJ545NS1b8F5L/TOpmTCac7RA+vhCc4P4MX1fWluU
	OA/CaWMjEgXE7WqL6tGqPLzkpGqxLg+wwWVCR1u4XfTkbYLJpk1g5RwO0KxMzzVgf7mkm8bv84O
	3KbCV7V6wTSXKpXKrAPTQZ76L3NLjfR/tDdl9GKH3o138KEsDu3fDv1kBJC4mhtq4v3yhfo+qJf
	J89OL3iVIxUQkMcPgzr35H9OH7hnvRA78JfnuxRrwjFyG9g25y5tY0w2D2sgkY7EjEQ==
X-Received: by 2002:a17:90b:1a8f:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3bbbb8e2a16mr21950626a91.56.1798687105870;
        Wed, 30 Dec 2026 19:18:25 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:25 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Subject: [PATCH v2 1/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
Date: Thu, 31 Dec 2026 10:17:04 +0700
Message-ID: <20261231031705.261930-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231031705.261930-1-phucduc.bui@gmail.com>
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_191827_115340_120118AA 
X-CRM114-Status: GOOD (  11.22  )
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
Cc: Heiko Stuebner <heiko@sntech.de>, Shawn Lin <shawn.lin@rock-chips.com>, Liam Girdwood <lgirdwood@gmail.com>, Romain Perier <romain.perier@collabora.com>, Rob Herring <robh@kernel.org>, Binbin Zhou <zhoubinbin@loongson.cn>, John Keeping <john@keeping.me.uk>, Bob Hui <bg9oxa@163.com>, bui duc phuc <phucduc.bui@gmail.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, linux-rockchip@lists.infradead.org, Hsieh Hung-En <hungen3108@gmail.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org, Kees Cook <kees+treewide@kernel.org>, Jaroslav Kysela <perex@perex.cz>, linux-arm-kernel@lists.infradead.org, Takashi Iwai <tiwai@suse.com>, Chancel Liu <chancel.liu@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

es8328_set_sysclk() currently rejects frequencies outside the predefined
MCLK ratio tables regardless of clock role. In consumer mode, BCLK and
LRCLK come from the CPU DAI, so predefined SYSCLK constraints are not
needed.

Allow arbitrary frequencies in consumer mode by clearing sysclk_constraints
and mclk_ratios, while continuing to return -EINVAL in provider mode.

Fixes: ae884ae78a23 ("ASoC: es8328: Let device auto detect ratios in slave mode")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tag 

 sound/soc/codecs/es8328.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index 554e0bd94d91..91d69750d910 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -586,7 +586,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *codec_dai,
 		es8328->mclk_ratios = ratios_12288;
 		break;
 	default:
-		return -EINVAL;
+		if (es8328->provider)
+			return -EINVAL;
+		es8328->sysclk_constraints = NULL;
+		es8328->mclk_ratios = NULL;
+		break;
 	}
 
 	es8328->mclkdiv2 = mclkdiv2;
-- 
2.43.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
