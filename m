Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C5D606A31F
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 17:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KSyPUb59;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=L4D+R2Ka
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4fP8WGpA6d6tEp/3qEV89whzTBIUR43m42pcr3eomQk=; b=KSyPUb59Vwe3bfbfyYS2sRSAMw
	1y/fhVRpLHk3hSpLY/pHEj5rxXEQWSJHS4urEZ1N+jnNwqQCeDKzQPjyFMZaTko6eqDCYHg0B2ic3
	cCOYc5H8RUlb3wZDaSKiqG7i0vomp5Ky81Qvq4cMp5r8F3f0rvbsnUml6nz6+qYF6HXv1W5iR6Atc
	Kkd59ig6OyAqYV1pBdCr6Mjoz2q6g/QtvnsHWQ9iKlZHSDh4FFZijHMmgr2sA8hJ3llJGTjJ1pnam
	zEGIkblLZ0ezlv3qOVvNuroZLOaksbbGXBH5W3vdSY553FpPsLy1bCrS7dydkaiHovBNZf3YZJfjN
	K6B1BKcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ8X-0000000DvDd-0uPr;
	Wed, 23 Dec 2026 17:28:25 +0000
Received: from out162-62-58-211.mail.qq.com ([162.62.58.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ8E-0000000Dutj-1Rdq;
	Wed, 23 Dec 2026 17:28:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046881;
	bh=40f8dkOjLdJwQ+x/3o14fJaGO7m5Q8nmIbFdrscKzsY=;
	h=From:To:Cc:Subject:Date;
	b=L4D+R2KaaRKP5zQ5PByOrw/Fsorsl64OEf64WR0x2l0WOSafw6rh1RLZ0/XVRR1MR
	 D7UetvunDTyOB5+wQ1FFRVeiKIeL3Eh9j4DoMMiCr6c/Z8Jtep8l1zGbPq+WR97qpN
	 vdvIbbJ8XObDn82VEGFFtXU6XP64TjMjwS7x4D9I=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 6FBB00F4; Thu, 24 Dec 2026 01:27:59 +0800
X-QQ-mid: xmsmtpt1798046879tmbr5g2ue
Message-ID: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
X-QQ-XMAILINFO: MFA3rFz8fXqr3T7wwjv7rJtyIP8FmZFCPsxN3lNNiVwakiloyQ3rAUKf9ob3h1
	 lhYbL0nO5Ld4vw8mTEX2EKzUjDOMCMSyPp3gFPQtX6BL5Opqo+NvG65r6VhveBw71wsn0j+t1BMm
	 le+Uvf1S87PzmJ6lzmJxgVTDlj6sDdAu8QGXFLPH1J1aYk48ZFQYmFMYBKTreZaI/tb/2kXeWWUo
	 3diBZ9weYbEy+42gnmUQIckyZQ3omthSfC+l3pe5FV1daLgyBlckVrsnCtenYvxKGmZZYQ+vbBBN
	 vQaU3gWgu6NiCkxnfsfFqjQi0uczHB4mO0YS1cEWaLZGTxpYK5Cy17oW9pxOhDKA4YrUI4ST7V9U
	 7D2UX+dKiOmQ9Ka4rDO7GrWnj6lu2opfs7uwmSqzo3ZsLpzRp/LDzAFEHQDqD5niYFOxlhbA8AUc
	 p+g5J5NMvR9/up24ZukZfD/qWK/zwttGLQVBijvjBVI+HwMNlomvElrhB/rMIJ1A/1BOGAmTEVt7
	 L4j2DGxerwtkejsvUf5UwImTqtShex5RNKfHeXBRIw5KvWDJL+G/riiMX+Q8dy6uUE3w5LI2x16l
	 5EIzJoLv4KgCmGIPPN3/siZvyT4fWv/YboqFI8nGhMqQFVb20dsfH7Ydt0Ar207Ww/DuCLh43EB/
	 0Z4Ube/eQ1QbIh90rq3BWo/AttHzZRjApedtu+NJWv3G3GbTLNsanI5Nryq+nU4IQOvGfbDPg+jx
	 sFzod3Bd509G6SRzywsP0Ggtdg+Fzjl/+g+4g+hSw4E8D3Yvtuxg9l11u68XbU6M2PJYymGR9XjS
	 D8H2MbT4R3XNmtbKRuqFDohifU0Ag4vilzUWuSjigF64PHjExW8DUIJK8bGEsTU9hSrkYlblSbdg
	 CPIPv3W33IspKp3lTcXDAeraZR9w45OxRoJ/94+s9oO5KICbpBuGXLchKkP8ZYg4pdsBWyVzlRxZ
	 PmLShDEWBN4UFK+c/bTrqd1WKfc9z2rJ8IPDj4m2NornAgWJtkuQp8QERxvphoShA3fDIpCdHYOO
	 Bc42yWYop33jg7lfHHgxaM7PFHnnDp0+6Z8MtSVm3sHxYbJWJSzcU1O44NX519daQdYPQCVgrECR
	 Mw0aGwkfSnZi7kx4I=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ruiqi Liu <Pnut@vip.qq.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: soc: rockchip: grf: add RK3588 PMU0 GRF and UMS
Date: Thu, 24 Dec 2026 01:27:58 +0800
X-OQ-MSGID: <20261223172759.41482-1-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092806_957677_81CDF55C 
X-CRM114-Status: GOOD (  11.07  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
General Register File syscon, which hosts the persistent boot-mode
scratch register (PMU0_GRF_OS_REG0 at offset 0x80) used across warm
reboots by the BootROM and U-Boot.

Also add BOOT_UMS (REBOOT_FLAG + 12, 0x5242c30c) to
include/dt-bindings/soc/rockchip,boot-mode.h and allow "mode-ums" in
grf.yaml's reboot-mode patternProperties.  Upstream U-Boot already
defines BOOT_UMS with the same value in
arch/arm/include/asm/arch-rockchip/boot_mode.h and handles it in
arch/arm/mach-rockchip/boot_mode.c to enter USB Mass Storage recovery
mode on "reboot ums".

Testing:
- Verified with "make ARCH=arm64 DT_SCHEMA_FILES=soc/rockchip/grf.yaml
  dt_binding_check" (0 errors, 0 warnings).
- Verified with "make ARCH=arm64 W=1 CHECK_DTBS=y" and explicit
  "dt-validate -m" on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb together with patch 2/2 (0 new warnings).

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Research, binding/header drafting, and static schema validation:
  Antigravity CLI.
- Independent cross-vendor audit: completed via OpenAI Codex
  (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 4 +++-
 include/dt-bindings/soc/rockchip,boot-mode.h            | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c138..b781f8a7189f 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -99,6 +99,7 @@ properties:
               - rockchip,rk3576-ioc-grf
               - rockchip,rk3576-pmu0-grf
               - rockchip,rk3576-usb2phy-grf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rk3588-usb2phy-grf
               - rockchip,rv1103b-pmu-grf
               - rockchip,rv1108-grf
@@ -234,6 +235,7 @@ allOf:
               - rockchip,rk3036-grf
               - rockchip,rk3308-grf
               - rockchip,rk3368-pmugrf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rv1103b-pmu-grf
 
     then:
@@ -246,7 +248,7 @@ allOf:
           patternProperties:
             # Negative look-ahead to disallow unsupported modes. The '$' has to be
             # part of lookahead group to work, instead of trailing outside of ().
-            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$))": false
+            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$|ums$))": false
 
   - if:
       properties:
diff --git a/include/dt-bindings/soc/rockchip,boot-mode.h b/include/dt-bindings/soc/rockchip,boot-mode.h
index 4b0914c0989d..6d4f55613474 100644
--- a/include/dt-bindings/soc/rockchip,boot-mode.h
+++ b/include/dt-bindings/soc/rockchip,boot-mode.h
@@ -12,5 +12,7 @@
 #define BOOT_RECOVERY		(REBOOT_FLAG + 3)
  /* enter fastboot mode */
 #define BOOT_FASTBOOT		(REBOOT_FLAG + 9)
+/* enter usb mass storage mode */
+#define BOOT_UMS		(REBOOT_FLAG + 12)
 
 #endif

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
