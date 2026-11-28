Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C510606A31C
	for <linux-rockchip@archiver.kernel.org>; Sat, 28 Nov 2026 22:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QT9Ub0sM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=GVa0hZRr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=42X+WDEQ38OLYIeqNJroiLR/8KJW/haAvbyHLoBL8hs=; b=QT9Ub0sMsuXfpRYLCdNzDxLXVh
	WVoU6CpIiY/P+G8Sdr1uo/LhWN3wklmcXpft6gDKB4VoR4cUUHEROzhI0qqGS4/KnyNvbWissyJ7P
	C/wSuZETRlgM9c8pEeFtyhL1sDQ5reoDGG+YEO/j8wDRBjwLOlzqDqVokG39Ft7gO7516TU9BXi+c
	toIWKoxpi0XKeH+ZLtDp/PyWnbpR8DI562jfe8gLpkYZpvThGYPwlZgOxZyYa2e4YbJSIq1fRDlUw
	rPWfatpMxGM0eZKQgju+pZH1tseKR3ix8zACHcQspRC8FVpWRSGkMi0h77aDNNiaxU+xzSHjIKhOV
	u5at7lOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQX9-00000001FcB-2sDy;
	Sat, 28 Nov 2026 22:04:39 +0000
Received: from qs-2005h-snip6-6.eps.apple.com ([2a01:b747:3006:205::4f] helo=outbound.qs.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQVe-00000001ELW-39HU
	for linux-rockchip@lists.infradead.org;
	Sat, 28 Nov 2026 22:03:08 +0000
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id 452031800212;
	Sat, 28 Nov 2026 22:03:01 +0000 (UTC)
X-ICL-RepId: 01a2242e-dea7-7b5d-8752-c58bb1956b4f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903385; x=1827439385; bh=tJuDpsfV/j3ZrIY4lV7DFPDZq3GS+aTygTliYKNhL0s=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=GVa0hZRriH9D3G7cNeWuSn3Yo/CBSsUrPyladRnj1U57FVL96DaEhdRipnykCywydr5Fl76cHRbVdDaq7ZGJZ7qTqF3vJ1WeAHuLyfCys1lWGc6GMuX12nf8sCGIK/Z2QLN7sCEkTBOWYwW4ZKh8y5QL4yd+BVBUL0Ny7Qf37tQwgAwqcb6FGWctULJwNfOEUMTClvLR5w8UQdCq/MVJobxB0bCFkJ7pVbjqJgLYlCcL/2BHqwytzSOuL44JHRgHqdaBpFAljZz7S4zBNwjY3aJsQfX5DzpbnRuTq4rV5DYHaQdW6AYR9ft5lsTNFChhhDh1vn3cpmTkI9rJo1ZEWw==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id C253A1800216;
	Sat, 28 Nov 2026 22:02:58 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:36 +0100
Subject: [PATCH v4 17/17] arm64: dts: apple: t6031: add avd nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261128-avd-v4-17-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
In-Reply-To: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX/6N6MPrrkyA+
 pbKeWA7FIwPoxdd0kuAggEbVz5DrxzFcruTwOsQmL0QDYWkyKrYGin04KMKECAi9ercH3E7KMHy
 DynScZkMI23QWOaATMtlQQFmC+5HgXDrkZq0LkFYDP8BjMe40rkO+mrPaYcf3AM68sUWW1mdJh+
 oZBp+RR1akk6SaNqJApRdcWlsrYEa32PmdrWZZbVoN+cyy9pwFXj17EdQtwHAU4O24f2d8EAf3m
 F2zKm2sb5nz2dwt+CSnapVTus1Jt8jLqwF5J89tu0n9Dop94ciqS/6RZJv6yGesLZVnQqpnyWVG
 8ufMojnmv2CmA0jXoV/o95kxbjv1G4HpfnJHcRyC6tlVGh9CWri/JzIc5dcDK4=
X-Authority-Info-Out: v=2.4 cv=cdFHPXDM c=1 sm=1 tr=0 ts=6b0b4f97
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=x1C4zziCqCbxjpHT2gcQ:22 a=v3ZZPjhaAAAA:8
 a=H9SxB0RbRSejM8bdbGsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: zZv1CqPmmKNeU2wD9hR6h31W7llh70WL
X-Proofpoint-GUID: zZv1CqPmmKNeU2wD9hR6h31W7llh70WL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfXySBFcGK0pg0H
 jM4NNOHHO4J4/uqoTvQgFXkCtslTMoXNRKBJtmBtT6yL7FKGJh9XQXAqd0guLxOA6rJmYENVN/V
 DrTHwMsXsoF4i+gljUQaIFc2w9sjlIU=
X-JNJ: AAAAAAABme4P7nRQjO43eG8+nioXeP17vVERLrlKf90BXEKE0n668fyoPqqtmmkrDd2HaN
 unTtcN2Nm0ik0m0RJC7SfXFFOdk94S4DolHGt6o78FYhUJ/qThUTV1WdKXz4rp4bfSt9Um
 vhlulIYyZ3nL0Ne8IYSHlRbWHRuNd/Q5jCxQ0FAIxJ5d3u0uFUchpVrHfP8bIDtAvooCIt
 o5YE6c924B8uVmRcV1L0VJZ+z9tOLxg7Jc8ZFV5L/x8Ec9EqQSddRbLjE6ItMGCVExSJX3
 kFuSBGSOHCTO00lBtYexKxjYpoYVW38Lt+5Oho/vfN1H/+LNr5R/C6ySzqcx8fHr9Uf58h
 6RIChz0LMFrIEKC82jZnyXDliOiWdHqptMOPyGHB+JlbNHzBTJplCMZIqWaMujKyAsh0y/
 K73oPznlnfMFnf4FWk29PAjRQ60mj+9WTmGf/SYosD1yNdzCveg5dfRO1hqxhSsLyD7toc
 QJ63t+O8ov5kLcGgSs4XjR15OceDiIAJ1ssAcQUnaJ47hjA5JSHal5dBk9CQcDR45mTeVQ
 sQ2lx9etlBnE6xamtPxQEXoaYI/8xbzYlxAxcJ2nRD6QjsrDEztyHc/c6Ev0ViwwAEH4kK
 TdnDeDSjGUKuQtOfRUSSLZxZVcCwcVxKGxW+QotqWncXd7biFM2FYwQrhvZ0TJUUGzmawL
 KoIEz3wTEoCvMl3hy7qpMcK3h40XqTFyUd9O8w2QUapzcYhEiNn0ahBWnH+u8BZkVgWuLg
 s2oeEZyLA2e/4r1FIqGtmh5dH0kdz3cIV/+rrwLI/Gp6D+MbUzqpuWLvL9LxZNono6jpzw
 q1zyCBSUGE1xiHw1s+r3bq7zc6xTaOCimMeBideHRYVRoFZ9iOdClMee7bAiqyZvmTz9VN
 lWA5OcR7RC3iOQa6nAITUa
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_140306_860136_2FACCF39 
X-CRM114-Status: UNSURE (   6.54  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 arch/arm64/boot/dts/apple/t6031-dieX.dtsi | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t6031-dieX.dtsi b/arch/arm64/boot/dts/apple/t6031-dieX.dtsi
index 1624651c1d92..4fc6d1575b76 100644
--- a/arch/arm64/boot/dts/apple/t6031-dieX.dtsi
+++ b/arch/arm64/boot/dts/apple/t6031-dieX.dtsi
@@ -101,6 +101,39 @@ DIE_NODE(pinctrl_ap): pinctrl@2b3000000 {
 		apple,npins = <200>;
 	};
 
+	DIE_NODE(avd_dart): iommu@2cd010000 {
+		compatible = "apple,t6031-dart", "apple,t8110-dart";
+		reg = <0x2 0xcd010000 0x0 0x4000>;
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1192 IRQ_TYPE_LEVEL_HIGH>;
+		#iommu-cells = <1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+	};
+
+	video-codec@2cd070000 {
+		compatible = "apple,t6031-avd", "apple,t8122-avd";
+		reg = <0x2 0xcd070000 0x0 0x4000>,
+		      <0x2 0xcd080000 0x0 0x10000>,
+		      <0x2 0xcd090000 0x0 0x14000>,
+		      <0x2 0xcd0a4000 0x0 0x4000>,
+		      <0x2 0xcd100000 0x0 0x10000>;
+		reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1185 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1186 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1187 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1188 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1189 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1190 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1191 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+				  "flag0", "flag1", "piodma";
+		iommus = <&DIE_NODE(avd_dart) 0>, <&DIE_NODE(avd_dart) 1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+		resets = <&DIE_NODE(ps_avd_sys)>;
+		dma-coherent;
+	};
+
 	DIE_NODE(pmgr_gfx): power-management@408e80000 {
 		compatible = "apple,t6031-pmgr", "apple,t8103-pmgr",
 			     "syscon", "simple-mfd";

-- 
2.56.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
