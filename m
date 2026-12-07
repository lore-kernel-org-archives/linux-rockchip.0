Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029E7606A9BB
	for <linux-rockchip@archiver.kernel.org>; Mon,  7 Dec 2026 12:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sCQIWez7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqLp8jqN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MBYe1/oLAQ0QJQggylKQaNkVvotRSI6BuT7zK8tPCjI=; b=sCQIWez7r0MgBRn60yeZVvHk93
	7j1Zd/ZsrTb5zPuxTAo7hqTum8Ll3yJLVd1wIOTfnoPuf8h6ww4xrhfMPt3Jjv3cdvhpyh8739t2W
	R55qgW6KTWUzX8vkUiWfuiCW3DIaUSxJVRsHpkFuUBup3s7Q/oh9obrfe6RWfXcLveeQd7f9lNwim
	MCfQ87nc4Z6jDfLX7iK0iCzH0HqZnCo0CrIGf2cHIMtgeslx52yJ+M8y3RtMjxxkBvn0gCSbbB2kL
	nBr2YC8tVMbVGFWY5o61PgxnOrCRqW5KPJgY+0VBBjhQRNqQgUBF6ADBMLYuCCbaue+XYyuYbFcpm
	E6WJTjCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9E-00000005fyy-1oCx;
	Mon, 07 Dec 2026 12:48:52 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9C-00000005fwt-2EhI
	for linux-rockchip@lists.infradead.org;
	Mon, 07 Dec 2026 12:48:51 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2090832b3a.1
        for <linux-rockchip@lists.infradead.org>; Mon, 07 Dec 2026 04:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647729; x=1797252529; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
        b=kqLp8jqNoMNfTeG76Hg1MYCKoWyKOA73PRy7WzCVqpJUfMx2AF50hECY+1fFO9hj9c
         L7thEpjj6unPRUd3xDUtU8XXKfidTVekMiXKwy8T5qyaQX86/tUF9AyoJjyAbyIrdBxj
         oeWLCqshw0rz2hq8sF1zfr170DO2Tx/ITJ73ulmgV6WfiXOSafE0pBzU2DatCZDTYLYw
         TObCPtaxsJS5+EPZiK/leAswtyBuRPrCNMqoGmQKvQ0WUmAikWy51eUMg/8IDtpgW37W
         jqys6uSw4eGYhOKS2qmXAntHLeGRHSakgBXaOlyD9iVzKR5CqIOLfHbedQC9WYaEZAZK
         UC9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647729; x=1797252529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
        b=xFaHx0B8Mq+DGhEsLVFlPkub8/McmHxniunkylDIbUXPK0yiMEsWGL33ZdX3bQr7wI
         bprsqTePAaBIFwDUInFWQBP9vHrjddSLFaWsqdP03VNLB/yGAfoFV2zxE8QfuqJcE+4A
         Jqbar91TIafLOP2f3s7r9rgXDbdFLyh2M2e4bgRhf5A+emiQ3Ayhz2eSHXToxTvC7HYW
         O/Ddh7iFdfilZQh76jrrXk4OP7l0xlsZuQcIW4u+VocevqXaKSit0I7scew2YwptXW0X
         1ZrMm9Dp3uooyv1sVUPiBtCaU4IdepuCx83p7/X2fjNKOU4Lzm8Tnd+UU7L5GnKMTAIg
         D7GQ==
X-Forwarded-Encrypted: i=1; AL+hErG8IclJ5+WD9UDP1zZA04ah/zOm1WmMNYjt/juWHbqD8F03OC1YJpSihSi4Yj2uSDyZa2uO5dpT+2IOYwUo5w==@lists.infradead.org
X-Gm-Message-State: APuU4Z/Is8xxRqboQ6UbYfY2YjSzf4sTO/PNxOg2s+zY/XYUZpxsy/5X
	cydtt4Va+5Kv8u6n1SOqbjQEJDIZyhprxDjHgxkI+uLbhYhYN0jqFG6p
X-Gm-Gg: AZFdTZf+tqZRxJX0/LDwhXYtE2kGqgcCjszU7yJBcaq06rlxAGLb/FMGqJ4XG8RecAq
	Aq+fqe/xJT6PNlfG679FsE4nEuECoNlWjaQtUGi2A6drNT8blTkJ8KQjsVS9NeG5v0VDq499mN4
	hqWif2ZI65fXv08mhPWt3+c8n/bD5yIPYXPCAiefqdDXtjO1mIqQYodmAbq1eAZQKUta+Urc1B6
	NYK4eAKUUCJV91VqCgBKDxfUMZYIhPkCSHSFjcS/MVFK04ao2o5Hyc5Kl94RgGwtZlM90TVBqKl
	bNveoj9rc7izGiv/wwmnvbGU3sD5tfCh8YsmMuBZZZYVdZ+RLC8CiHJAYxVY0mtsCwOlOrtuxId
	UIN+Qo5lIt2LguS/yKHUPylqu3PgS6mWo1VuZ3hEWfaqitKJFvaw1pHhtXULA9LAmaWUVNYSuwk
	0Ixu9s1WrHJwuxqrSIADLk0QkXNG/ujkrwYNmUrV1ZyW/bm7jtBfPsNrVKFON3MJCdUatMXLAfw
	KDIkbogsE5umpIgjaYDHpyb+KOBUgJeSM8pANMc4bC51M87zJh6e1Ch8V2k1X42pr6s75SpKGoI
	FgYrY3TgoK5LEgqSAPBQJfw1vKng5ORWZqaDCdM=
X-Received: by 2002:a05:6a00:174b:b0:886:84b:3e92 with SMTP id d2e1a72fcca58-8de2e9bc391mr9997544b3a.56.1796647729506;
        Mon, 07 Dec 2026 04:48:49 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:49 -0800 (PST)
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
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Mon,  7 Dec 2026 20:48:36 +0800
Message-ID: <20261207124838.434594-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207124838.434594-1-jerrysteve1101@gmail.com>
References: <20261207124838.434594-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_044850_577035_612BFF88 
X-CRM114-Status: UNSURE (   7.70  )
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
