Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0148A606A339
	for <linux-rockchip@archiver.kernel.org>; Sat, 12 Dec 2026 08:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MdQCpWzf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCllkm+L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N9YuCjYv8QLQPhzlZCTLbgKzwK3uHrWzObm8g3HiJnI=; b=MdQCpWzfI69+UnVmrFb1RZgMJU
	c8l533jyQnw8F2J0xSxybulSVMCdF/zN7dxXQS4dJEPeQsvk+m//3ELY9zQb9EgiOt7zJqZTVOIXz
	/W/DMKpXoCEmmK15E4o5rRGUgD4+K0xaLSo02jcsazm72wHiIu9zbdpCHbfinnq6Ig6eJTghDBzOU
	oOZqQDZE4UOjxHn7NIqZnzwhYAGWLyIfWeL2WIe2XnNJKnmjTEjZ71MPjD8fTGLJj7S+k2hvhBLVm
	95jkp3hJn0I2PmTa2UbNWXgJ08ovhQq+VJhoNCZopk2FMPD1vTJneYO8OYBazQyQN6GlC0DoW9Y1H
	K34MSTqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRN-00000002gxs-3o5X;
	Sat, 12 Dec 2026 08:26:49 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRK-00000002guX-0UU9
	for linux-rockchip@lists.infradead.org;
	Sat, 12 Dec 2026 08:26:47 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso821035a91.0
        for <linux-rockchip@lists.infradead.org>; Sat, 12 Dec 2026 00:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064005; x=1797668805; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=QCllkm+L6CHEv7f7ZUrvwwdorpItgd4mKNeyWqSoDlSDN9GLqBC13s5ssMwTTomeID
         S+5uyx/t7EX+XNCOq660ehqsZCmeHL44vStSRpqgnQe0WqCyNmrgXFhOldfv0jnHGkrg
         uvRPZOxk7HW+6m08/xwPFknFRvValEVaWtX4iloKFlt0i3PwNRY/O8U0R5PZSBSOflTa
         mPfGIMi5NPUEDT6Lu1qi3SojqTtqqGMB9dGSkSaKW+DCmcuBHf7ts2GEmtOZiyBS3JYr
         rO+62WLQucKZMQwRw21TxNCKwAj1NBGl7mlfSdgGjCtEW31zOh+4x6BgDR2xF/+jaimp
         q0zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064005; x=1797668805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=BBiVraw2lkcRIeQDpiCVv4Bj5QYwAzjeDmLoLj3oCQrBhQHV2T6b3svCV4sb5WBHyR
         tNUpD86LUR/Yj4BoS0QkdH1ua/64Sl/qZsVLLAzymwMF7bM0DB+QaLFUI/rpIQzANvPa
         7T/sav0Fqxg3gkenjM87pvxMmGGGuK0hlYhNWFs3FRWK38s0kmaoAyL3V358HN3gpWrn
         5YdBOEHyu2ofogLdosVd58eyaPBLh8GpM+ecTNx+lkUkqca2CHSEH6VBSqsMLDFPPZnn
         3NIQIbX8plaNuyVjxT39m63GSJngExzKDjOghxpQ3W5P19LcyHYcdBlJLu86sA1wm4Dn
         koRQ==
X-Forwarded-Encrypted: i=1; AL+hErFndPh9c+8HHk2rZCWJ1yzvefxFAhLKrQ82tQFv4lvdaKTDta4FAsBw8AwUAHcSc9mWakmbvzd2EPD1M8GmYA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHgaveZZysc5/WFBAfe5djXP9v4QfUHQUcZa9RaiIejUJGNnFas
	f8xxbMPyscBNX9749ADCFP83330UOu3zO5ea2v8Ud16bOMloh5K2MhU0
X-Gm-Gg: AZFdTZfXha739D1/NxqpfIQ8QEbsHsQmn/Uv3GlkkAr5zAlpSmT2y9e8saIPE7wGoPR
	aEl6BOu/EMpN/iZmmI2Snrx5BlZxEnHwlQJHz+zFhzuZxmom0CvI1+XfcdVpqNf/1hLqcSz3qcc
	t+Ras3FqILnaySav6GpfrSUw7ngTD/nqJB02hzEYKcxLfTu5gz4aeHrbjOi+nQ6SR9kyRVkIOh/
	U5joV4b2g3juvRKvI4ivkWEl+r947iWZ1oypzW4ZLk1u3CfzCe/sPW4d0lIjRzogfNWe7Kw96QR
	ccQtarH6+eogMfKMdJdFNmO4dpiGdyEoEs4s6Uid6k32X8+/EQQUuf3+N9urftQfQ6y9yGJPasf
	PkJ2Zbp5bHCfq0Vgud1JJmjj4KSf5IATe8uDZH1q1itP/S6lHMGqzrlCS3ObZN2FaRT865IA440
	MxjoxZMsE0pWIDVGI1DkG+BR60gbxTqTBkVS5kcSJL4apFp2FgiZV5dJeYPGPLsw99jLghHxHCa
	nxxA8vZVFsB4cO8uDtGLJVCnzk7IjWkVhbazuyHhR9mVPpKogx3dlo6vYgBD4Q5eR3jJN0O2jSV
	ifJ0AWAS1Jk1qdkP1TrSifpcfwRqFyAASaZH//aESmT8u5AwNQXRWtKNpI7NFeqCoxGjrVS2544
	mRkhHPSDhC1f/w2tF+xo=
X-Received: by 2002:a17:90b:3ece:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b8e9fd888cmr206941a91.29.1797064005185;
        Sat, 12 Dec 2026 00:26:45 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:44 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sat, 12 Dec 2026 16:26:28 +0800
Message-ID: <20261212082629.81478-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_002646_724223_B45A47E4 
X-CRM114-Status: UNSURE (   7.34  )
X-CRM114-Notice: Please train this message.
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f34..5bffb090cfb5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -904,6 +904,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
