Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB71606A31F
	for <linux-rockchip@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p0eAsaN/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IQhwEDDp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0tFjRLQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JTOBGsc45bexeubqgclo91g7QoKMyInJxnXj6Bs3/Q0=; b=p0eAsaN/+gpQX5WelujyJCOTR3
	EoIxBAoMMabIONNf3CyTkhP6/DB28j0NBDXd0aPCLmkUKlaMqGzOOqnn0E1JPIcR3YjdzlkNUOdNP
	czGXqc4hVzOmY17v1UkJtctTIYrzWFKxTcLCf6Lj0TfbMgn1UgJQbMt8fnkDhxK3M9M+vkBdL6D2S
	Wgr4ffGGOsec2EFmfFAQ8j7WVjeytn02KyUclOLPnkaVkowavG/Vw2rRye8mUMi6CS4jMZUQtrwvD
	e3TJEZg4Cy8tkJgE4LGFsjCdFzRUWPJLsAgXD5ipPWaDd8GyPinOTvnPtHYejD3BRWOl3+mCTPSFT
	GsVtN7JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ18-0000000ADkt-2BDq;
	Tue, 15 Dec 2026 10:44:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0i-0000000ACpq-3nia
	for linux-rockchip@bombadil.infradead.org;
	Tue, 15 Dec 2026 10:43:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=; b=IQhwEDDp73gQW5pWx3imnFNx9t
	WwIOb3Sn0iH7jbYKohVpksD1WZXIWvB/3qF9TnC9leWwidCM51MZ7bpmYiftCYePWiIRE/tfqEkLm
	ZRo1rJvAWj/ZP61IloHH21UbgvAdW8yQ4KglTM+0SxS2pWmqxGlExl/AHfxJ020NwkOzAFana2N5t
	Nxh33rQJen8bMPxlILxoazhY0M4VOHOA78O0l02KZNrQKyNNyrEA/umtEwsHo7VfaOdz5LzAuL5wm
	640g6DKHYV6ZXF5GkRakBB7Y+/YhfD+1E+VtjOm4hzXoVnCdVJb+v6+LSaMYTmrA/boMpS7Q3vt6e
	egvfKxRQ==;
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0c-00000005VYb-0Nao
	for linux-rockchip@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:54 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso5792215e9.3
        for <linux-rockchip@lists.infradead.org>; Tue, 15 Dec 2026 02:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331425; x=1797936225; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
        b=C0tFjRLQRNq0aoQx8GGHqlQB2/YzUij7cVfutVEd1S5DKIdhnJ4mS1OPQxoOkVgO6X
         T7MGyLZifpYYXTQbXC6LMc/UVy5a/crsLEY5VGGbO2ZsDGrbt2kxrdwhhMJgmr56B25d
         H5ZZzHL42/Jvpte+teOFhbmmHTxpQRpdu9T+0hb6WNYG4nrfyFsoYItd9ttF8ipxBJiH
         G34SC+LXqdY+1F9lNyfaAUj+U5CFx4XkLMI3Er2YcNjVYvbZMiT/DQwBMSSknRI/o7qt
         WU9xu5AZ+3P+X/Zvp4X7m1j2B/Frp1eXpTm3DWOSEezP12Tn8bxxlO/AHARvyHMfvSO6
         +cTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331425; x=1797936225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
        b=XJaQZ54Voc/5D8w8Q3ev763qBJ6aWbffNXpRc+f6ysU5saeYBXMhLuMA2zQwJgE+gV
         Z4ydNxvBQv0404JYi2S2stRgi5UWcfrvAvOtfHRnLAAn1HHy7ytVQpG3j7SL4kn+Z2ae
         sWtFp6TVRDPUFxgE5FIuaGa2AYzV894koh+3OdgNYWedhYpc1ZfewrU8k8qgf6T8Phy6
         aGA4SdMQa5vdUijZYWROUHyDyS5NR9DnSVvye4hK2+Wr8W32RA1Es0RrPJVuYCMSNZBh
         /xC3i1+4rEPx+Paj1E1vENbD3mjdWU3mC2AAy0140Asu7fI+f6Tth1YDWrH0lCpdr6bB
         rExQ==
X-Forwarded-Encrypted: i=1; AL+hErEORfWOaAsbIx7mCGhgZZ/qgUbPmj6+ubZ6EvhLD8rBpk5tO2fddv/NhH/myJbjgwxCxvPg/TnTPrHQ01jGyQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8BTtY2djNtOR/4+L+FbNFT4gsf9fY/dhUH2yBlmvW7W9+f9fXe
	7K3ANaa85Ostj4qfDauyovaZko99kTaaysW/KB98tU723J8YQSdQAGeb
X-Gm-Gg: AZFdTZfAqhzbFoqL54pxcEkm+HLDYKSn66s8kGkZSKEZadtxkJXbRHB6cNPaobH53ZL
	t2AwGXJef8VSV2xmJLXin1VSuWW1C5TwPF2rDoT9/18/Dd4f6rqxUrt7r8PEDtc0na0qiQmokhK
	SqpLIwasn2p1VfuhtOIbeTxEBBxn5t59K8dr7ZdHAZs57h6O0YwDBdJS/3vkA1BC5K40xE8/dX9
	XzGzkBeVOSVJvjSdMC8rvGPOiNbdOG3e4sfanUKzdXlTgnDYJgYjvIBPDgFK2nu7Y0Ibr5tRMlZ
	MdiHRK34yMwLCeeTJKEf8v8udBDD8YvrFaedP4+OgmoucIa9cyKHi9mdKkQacF0+Oa9TQSfQDBh
	RdQfC+cZI4O3E1JSAzrCbxMzpwt7ZrURksj3+r14yRBF1GJgS6pudWe21DKdzI+YiDdvHsbVMt0
	nTsesCff1B8S+9xdG3g9NV99gONjXilsdj4kAbrNLgHRY4FCC8FOSMt+ElQ5w2Bo1xvl2rb9c0q
	syGdAr7PcbqUnjOHuJ/L7KDUg13I5xLnywaR79Zb2R5OhfFIC5lcwcqkhqPgnXwgD+2fqdh/NyH
	2qoYpPTge4/JwotNEh1AzJCiYO7b/5fpJhgBhUsOaIfWPhtp8mKk6/V8sCfNW0IcxIiIt5AsEQQ
	r
X-Received: by 2002:a05:600c:8b63:b0:4bd:8449:7900 with SMTP id 5b1f17b1804b1-4bd8c4fbe29mr28732495e9.35.1797331425053;
        Tue, 15 Dec 2026 02:43:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:44 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 15/15] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 15 Dec 2026 11:43:32 +0100
Message-Id: <20261215104332.1959585-16-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104352_587022_8C6B6704 
X-CRM114-Status: GOOD (  13.07  )
X-Spam-Score: 0.1 (/)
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

From: Jiaxing Hu <gahing@gahingwoo.com>

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error. Jobs before it
have been queued already, as before.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8c4d04880..40121f29e 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -719,8 +719,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
