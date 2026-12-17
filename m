Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EE7606A324
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 00:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wsQupeDD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oV8RfAfv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a1tUiKDvG958gs6iePWD/EQ5BDULflPaxyA92JEWpWM=; b=wsQupeDDTHT2+ZJsAilP+i+1u5
	x8PLWEphYVAqdknyokWlLxMxRW3C03qhjFkhs04d2ueGDZ8f0i+eKDVLwwI7z805/tL3M5LjoOtEq
	sle4sdKutULqogZwFG+XBBbXjZyWOWQW1YSsEOqRDONKTrzjXX9+D+xM8lCwV1WC6IvV8byoNaFUC
	JtPVzxI5nE33yhOkXZcXd6DuL4RQt9KpJPWbhyqwbKTp3OizncmEJjSZQH2o/tAAbQ03N/AzthWrW
	7E044IxM20Le0GfImDt8s6qAlZfICQXZADAqUGXYHjyonUn5ksFQBMAhezYwmGuwaUqvXnWbR0bz0
	WTO4b8DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBz-0000000FNbv-28VA;
	Thu, 17 Dec 2026 00:17:55 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBn-0000000FNMC-12GP
	for linux-rockchip@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:44 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso395611f8f.1
        for <linux-rockchip@lists.infradead.org>; Wed, 16 Dec 2026 16:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466661; x=1798071461; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
        b=oV8RfAfvOn9io1546q4/il7yyinkVFaJI5lo8LD+zzdWs3z8FTjDx4qouia+pbmcj5
         4PFycsOfV4bmyzdyXkL6c00LlzZ/hGEB0fm3H9/3Xe3AMGMhFmQs9BFwTg/PPcsJfqtC
         +8L5AQYhaZ/fxg0nGs2TfUNxSOB4jmhUQAxmwa0YEth4b1r6k4y2YpHd0KO3dZBX4EYe
         Dj/zHAGLlKh022bJ1yNaVuZI7qwbgI40DPxAPgT3lAdIvXySXlARbBH87ishkkHa+NJN
         cbwc/3LJeIuPsTLMoUoBadG4X4Um9eXVt2v4hKI/64NX/O+I+J2w3s60nQLEatdsaiTI
         2tHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466661; x=1798071461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4t+v31KSNytoOXPX35SSXJPtAFVP927f8DV2m6PYRw=;
        b=MtlkH+jVlv6DECqEu4cVIbOOdbuIxXmL9RvOiNh0MJ4FT5dJGeji4bqsxzZKtzO3c8
         R0CZCxe5bEAd09AfyFTrdPz7yvsrqYErcXbR0EJ96w8rd9aOklO7UaEluEOhbsShvn2Y
         65ESkKjInoYOaRlD3hfpAioOA6Vvu/kkp4sEk27jy4ow3K/U93alIIHlx93Ek6PpTn6T
         thpPod4nm8zfJBv4fSZRjMh8vN1FyiuVwcKaqO3976AqspJ1R42BFSdB1T+2NIaFzemc
         nZ0aLm+dOz6phlWy3r+a7Y7GNp1hp82zOER/4Ktbm+KmaT5hi9gX79y3/UdhLE9r+UY5
         329g==
X-Forwarded-Encrypted: i=1; AL+hErHkzxQOHMWzhgA3+htiH9h9QhhkMoTtkM2e7HAtF4jEvIdQskdRn7vK0favWGdh2c1vv4Bljp1DJkZVeDxNzQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGlZAOj2lduVV7YJYMZVHHV6o17ld2bfuHpN3UWXbPyhFTTtr5O
	6JTZ9nIrLwncZ/++ZfNcNzCDzn7xcOg29Uw6J38d/UZ+OJqMoWhPIMe/
X-Gm-Gg: AZFdTZcQ0kcCqwB0xm8GxlBNQufkL5zaf82fMD7KTiJbQY+yCXdiA/Iy3iqCXssoxuA
	a7I9CqnJTehDw140j/+P+apadCQKqSUxkDaMp6AWp+5NnsVqJ8AXqz8VZdzBCwYnOaWBAt4a8gU
	pJMVMNrluGQcUQdmLa4GAZ5JLATNxVMfYUv+hmqBYGQvFTVPWdngEyHbdIQeyZz23rCRdkBjFuN
	2jhYd77FTIzSXe5CkpELGAEWXvTVq9B4tbvK7+8dZBufJCSm8SP+vBFBn2MPDtdjF8iWCACk8JE
	Jh9/urQLmk/nEcnhvNiZuPEanWCSsZtbt98xl28dHmKQL3SJRN4u34XWctEQq0p3UamQDHqAcZ9
	LXrjbhwKnatYyYfZjcJm6zTRNdw6rHkyH+OABgRhn83HV78xCrW3vdRXSJdtwxhPO5rDimtTBEI
	0HX+hYDjH0XmP00m9bLEoRSWeYdX/mIyWS//grmFh+4KfMU/csU0D+PSVMoHT1Zrf33D3PdcdCN
	WqOtwsDdsHP7qEfQiTQni3jI00Sh8cflijfjTAaDHimkn5uQ8RDdSLnK2scm+HGdDeAChCqih+L
	oLvNsAcqxFwJLdlP2nWLBLO6g0Tc0zCxVbmFs/oSlmns3gayP3X00RU3wHSAUrVgn6rFnfeKrNp
	uwt/KUiU8az+80VbaPsnzEsiF
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr3832822f8f.10.1797466660991;
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:40 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Thu, 17 Dec 2026 01:17:26 +0100
Message-Id: <20261217001735.3242899-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161743_290959_541BE4A7 
X-CRM114-Status: GOOD (  11.85  )
X-Spam-Score: -1.8 (-)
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

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 99d297167..289f02aa8 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
