Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DC4606A32F
	for <linux-rockchip@archiver.kernel.org>; Sat,  5 Dec 2026 12:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YV82ELiB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjREBKUL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GzfqzDjMV3U6TfwktwXhcpJKWSZpHVgfdUl+m6IHZOY=; b=YV82ELiBAplbbrWqA0qpGFeqe5
	L939xTp4WmV35/CPsqa+uFHv4b7yeik4b+hJETFm3JfjRjxhqgnD8/CTlF0jZ38JNe5A+mCfGVh++
	8JBvNGoK9PQzBXdDPsY1K3f0ETU0+N4VxZhBQZFcQNFe0+JByfmgbSG44PpLNDoUI6T6AM1bmVS7y
	se3kfOaZj3WoeH3zz1hSAOuzzMUXnN/RObUVDpjqd3zKUHuW/BsBSpRUqFxDg2WftoIuR2lrQ+QvE
	MiHWURP3GAusZ9aZydK1IC+4L0kSAwMhladtONK6Z5hwMXX/sba4flTCbvk3i1H9neJrT7Gvn9sDd
	yJBtUmzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZofg-00000002OKZ-1g0z;
	Sat, 05 Dec 2026 12:15:20 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZofc-00000002OJh-38kd
	for linux-rockchip@lists.infradead.org;
	Sat, 05 Dec 2026 12:15:18 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-ce13884dc47so45775a12.1
        for <linux-rockchip@lists.infradead.org>; Sat, 05 Dec 2026 04:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472915; x=1797077715; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
        b=kjREBKUL7ucRPYtwEmyRN907QCZY+k9JRbWtYoEr6IEaLFYr3zv+ZOKfRwyGPs0W3F
         728h0jpM6Bh8tpOwUGsbwiOBsngEYOyrvGi9FiPi7WMdpOVCghcwYvmqv70Enk6BkrTU
         6aJIQyrO/eeq6IJ3H57nkSm+KXUcsLlFkaTQ0aznvXJmi1y0kmLj/Iwe5bDaEVpC8nCW
         B8L0K8ROEKobjyqxOPMgnwbb9YJgsw3471h8CLVQJ4wRdGu2+CXP3QO6fz8vrw4RMcTs
         PBZmc2WuaO1rzyFjSTIh03NdYJILzJpRZusZ5ut1gBQFneTCm6VGkPHG35jZ3iUJV0eA
         JPPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472915; x=1797077715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
        b=r5M4wje8e/o7X+BTp9crUZ0pAvakj2Dr+wPXc4BuI74of6uSJNK8yDTyeOwkm3S9Rc
         IdjL0Z1pcGbHqzbfrWHU+kc1zJvGwPLImLkpTg6GduoFppG6rApqJXg1pkRhbgh2GQQB
         +3O5MmR9/aPwBbtj12a3QyJZkG4PTWqGGqLpvgd2GZcmPcx+y/tMlo1XJN02Z2tSXnY9
         0n0uAO86bPfQUpcmZAwZcIAsosgkEtuYwFKlWgKV09BI43Cx5QXLwZT+6nqNwnuaGbsu
         SXbsdYtIuJx66OEJmV51ast8JYgDK8AMdqdQUuvurk8bRcjpYwXlAvJ9ittNwNrMqZeL
         xH6g==
X-Forwarded-Encrypted: i=1; AL+hErGYz8g86J5YSdhZf3V4rQ/RRsu9gJ2Y1CruV7gJ28qgWO5zlGgh3Ma+KsJLuCIP9xK+w827fTl8MiX7gMOjqQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9o3YnwDrAtoymZly3gLeyHjiy8VOkwmkyyA6UkHrkTykjbp5ZP
	F0PyQRcWMwfRYR56S0hX12U8KdWyyHPNJ8EqcAVD/3/CGD1smioOgnqvHcOFj3cRSm4=
X-Gm-Gg: AZFdTZfvGgzK8DoHvjQEnzxdWfcuEnTmBWUblC9zXJKdksSPjARW60WUqRBn66kWybo
	TmAVHBmhQdKCx11f51jG3ehynVyqaoqsEnACpm8BxKXS6TEcNI7+cQO+DrjOC9KkaRrqN87AUPF
	500GskncdZVqU50wWUrBD+nJ9/edDBFvhKBFhWJewVB1dKGvor5ZPbwe0iC0Qmf3gwVT0tK0EXI
	9U5/L4fEjT9Dado6BOA/r4l9gLBJK8e1aklsYoArAeD9SEQw4UhJh9o1X6doRMtSQQmb0lO1Sz7
	IUYK8BT5Sj/8axyT/4fDGaLcUFvXjkCUS2Qw2UU8zrclURRZ3Jn0z79ciT/Ily4wdWCXKVc88ZK
	iWUqKYtSBAmfp8BmkJCUmkpWviZa+/pDwN3eaHW9RkIpv3uJA5yPgSzKMdZ5FbL1TIwsRtsuqdL
	oXjSnH7EW4wyhmW2kLWOxZqGbl/qkrvUW4ZQ9AFGPFsGJUK7ga9SGIg9Y2sCS4XSqdIy2GeBJIM
	05JIZrU/cVcooThUzqv37CxuP+1kmkTtCBmx+EoyAWmJEBneccE+w7vNkhKyDkkTBXhpS0/lpZ4
	YACl+cnyslxlft6kPNOjejiz4do1S6nLQ9CP/xg=
X-Received: by 2002:a05:6a20:431a:b0:3fb:a69:848c with SMTP id adf61e73a8af0-41562919195mr5188344637.63.1796472915474;
        Sat, 05 Dec 2026 04:15:15 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:14 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sat,  5 Dec 2026 20:15:04 +0800
Message-ID: <20261205121507.52434-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_041516_831561_5B19DEAC 
X-CRM114-Status: UNSURE (   9.37  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 257 ++++++++++++++++++
 3 files changed, 264 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
