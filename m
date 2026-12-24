Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC4C606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 24 Dec 2026 01:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g/5kUlst;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAip6c76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rii25BWO7aLYSEzUJHwb/LyFOYo/nYve6/LxYuGKBJA=; b=g/5kUlstWgJckA7AcEQp6tHWMG
	DihKGAOA4gGvogj/VT83DAA0vTM9ZHoMNkWdZNLIZ7RF4cN/2iHIE13i9k6ZEgtkhrrghyhOJlCE9
	VxW6kUQOGdK+rmBJ6KAEkBN4AOQyjT/Cin8Id2dt+rOlQWjPRvYH5s+OkR/GY6pAcL46gMWshDF9P
	hYWjozQOvfBlEo2DJZHlfmQgSM9Kose561SFjNxQLMMHDC9LvEPkW2vBXKLtIgY1td1sWXb6Wq8K1
	4wX0OvSn//Wf+I3V3z/DlegalwvPv8W7AxTD73HvMbfHiX9bmTPQF4mn3JKyo53sHREsnVSSf0EIM
	rod+8l/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgQ-0000000EHTl-1GPe;
	Thu, 24 Dec 2026 01:31:54 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfv-0000000EH3J-38Dz
	for linux-rockchip@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:24 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-86579a5c818so1580944a34.2
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 17:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075883; x=1798680683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=xAip6c76deyE6zuavulhVsat4O6mY6rFNQIAX62c7Acnxm2E2JV059A0Oz9EXatBrS
         uVypcr1ar9fWSpfCpN80sdPgGtb1KDFKCr4uGCgAl3BGmXcS81MLzesADRi6V02dHxlE
         EZQTVIec4j8/WBWza1cr8dYhsL81CbZ3AkIb53BAuI52lmBOsVoRBqZZkC6OnGZiVzan
         26yueI+4xaJCQyu2HHz7RlWWVWjfjzKzi2thLzaC/6SFCSRMehiqriFM6rsqlgnqezmo
         TLzGvaNkibj8mgGNS5/lWBIdZGOcKbX7XXwRnrsEO1Xb9UmIFzGqdoA0alUFGJIc7ip6
         fxng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075883; x=1798680683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=uZkjtHPTEVOC6VdQaNLFkaR2dUqmbZGPsn5vzoBXdufYWAOoPHzlBORS297Ez0aPWW
         ZSLmLONJn/7RONeRCH7fWdQf0TY2xJzx2o0P159vqoYj7ryhzfUEvNruHQw/Hp/n7quL
         SDoBIhgHdeh4qkJd+X0n0KsZ+06L4pcW/n6FFCLki6dXivecC3h9UNOpXK2fcwSJCz0j
         dIssR8MvaUVnDtHrCvPVaTTO9DM+b3hhMVs1wacOBWJKmFNryJnA6YOZVuxnsomkssxl
         TFvNSCkfdq7YJBVLTOTT1PUqoDFjy7VXKtNAIF+87jMz3mEMoEqX0UwxGKXAeMqp9z9E
         bFCw==
X-Forwarded-Encrypted: i=1; AL+hErE51vVXVdc5FHklwmMVNz69JWbhqwlsg4ll3Axaw5OBd1AfRVobLNFFcQoi3jmy9c0u5mh/k91tji9QO9Vj8Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEiWNs5yem0oZ7rZo7xbg7JNyQz3eOCxFv7jq7zPG8yMctCVOuz
	jdq4OawLGXjQVyib1yWiIuiLrIx14r9SRUmrBMJO9IPhtEq3KA8AKQQg
X-Gm-Gg: AZFdTZf2WK1E8JtpaDR3/uPxV5ilZqc6xcIngDE9a2txCtbLpQxsR1fPeFqSZlgk4nO
	58O23KoLEOOsBsem1aHe0hOzKmFdYOSY/i9h3En5Qwjt4fS+Z6p5jRMbXSE1VvLm4cB51Tv5V1s
	+ekGDJz6Xd02ZTBQq8f5Z7ADErE3Ry0j+Cp+ZmEVwFkPR3f/shQZDsWVgOgGGkQBUYSsR774z8a
	fmXt4a/n8F2rS6BA6V2h+bx62JT72fuYn4Mvb2IdNcaiOzDyZYCDRhBbgxUciGTlKVOWELV6FXQ
	OFcpLmulPREH4St7RcB6bdfu1I/Dh8wRFKlEhRPgR8VLoSUh8p85CYCZtU+DYPCPF+x4m9jhA4o
	ELaj3sGW3SOllr4KCbALvz8uGAA4Ki7QibNkhoXLohbmqf8SNcypfDcUDhapwH9F66zPQ/ob741
	elAIonOiAm9WfTha44kQb+KF9ftEmrS9Isv0LuXloJk9jy52sybW0/EBb5Wv2TwgITiVm20o/4C
	3g76oJOhdHFeVehMg0v9NSE1hQ3u4XlS5RNd24q4qxjOiAvwndepCkEq94ypdq3qVXdviFI7Hyx
	GVtXhugCOtCNpRBooMRXboR7BYzmKgAxRy1c8oMP6kj3fOJribr5tOOCr7h+NCMu2htYK3qaarP
	OsmlfVSqytCnxTnBqWSe0UZIX+sybh9xVNPBMSPkjzRV0VmbIdkKwinrs1zOAjx2eEK5Gx0tR7t
	GMKVq0hN1n1QlZnw==
X-Received: by 2002:a05:6820:6ad0:b0:726:f21d:d307 with SMTP id 006d021491bc7-73ac6d376b2mr5932908eaf.59.1798075883042;
        Wed, 23 Dec 2026 17:31:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:22 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 04/12] clocksource/drivers/imx-tpm: Release the clock when timer_of_init() fails
Date: Thu, 24 Dec 2026 01:30:20 +0000
Message-ID: <20261224013057.3518964-18-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173123_813470_33F296D7 
X-CRM114-Status: GOOD (  12.29  )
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

tpm_timer_init() enables the ipg clock before timer_of_init(). When that
fails, it returns with the clock enabled and referenced.

Disable and put the clock.

Fixes: 3825603a8076 ("clocksource/drivers/timer-imx-tpm: Convert the driver to timer-of")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-imx-tpm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-imx-tpm.c b/drivers/clocksource/timer-imx-tpm.c
index 92c025b70eb6..78f9ee161deb 100644
--- a/drivers/clocksource/timer-imx-tpm.c
+++ b/drivers/clocksource/timer-imx-tpm.c
@@ -199,8 +199,11 @@ static int __init tpm_timer_init(struct device_node *np)
 	}
 
 	ret = timer_of_init(np, &to_tpm);
-	if (ret)
+	if (ret) {
+		clk_disable_unprepare(ipg);
+		clk_put(ipg);
 		return ret;
+	}
 
 	timer_base = timer_of_base(&to_tpm);
 
-- 
2.56.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
