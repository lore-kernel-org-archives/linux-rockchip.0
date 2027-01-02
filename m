Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67218606A68C
	for <linux-rockchip@archiver.kernel.org>; Sat,  2 Jan 2027 02:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OEC08xhJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=IZeHV5nw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PRTf9+CPKwKdNzaDIHSmuWC6GrEJ+8u2OxuHrwjsDks=; b=OEC08xhJKnKCVYU6Jbv4spS1hw
	1okhTaFPTNUldQ7alyPKCKsPDdpqEEcuuv3OT0WeM1QYX4DJ5eYlEJpfKsjIAYE1kGjv+5OXwVsrm
	OqlfyklWfGjqpGkThtJV1mf6KdI+H9VpISmqgUrlKSsrYcJX43KfAGIMxXwXpoNp0aEWerWdXxBZa
	C0AlCnTbyIBOpp0VNHKSEJ2BjrWcvRgERBAR8GjVbw/j1O/zPjZPQgPUg6t+cS5MKp5QUwzJi6NRg
	ESEF/d5Yni5YAwc4+dkBgtKRqltSgplmdwSkhQfnQd3aPcRiTIaf3pQd2fPkJeKiKXzAYvRntXxvy
	JNp/1Kww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjopf-000000024O8-14B4;
	Sat, 02 Jan 2027 02:26:59 +0000
Received: from mail-m128171.netease.com ([103.209.128.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjopc-000000024MW-0dgO;
	Sat, 02 Jan 2027 02:26:57 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72fbd8d76;
	Sat, 2 Jan 2027 10:26:43 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Zhang Yubing <yubing.zhang@rock-chips.com>,
	Frank Wang <frank.wang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v2 0/2] Support lane polarity inversion for Rockchip USBDP PHY
Date: Sat,  2 Jan 2027 10:26:26 +0800
Message-Id: <20270102022628.832120-1-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa2d43885bc03a8kunm9ac838281da4b3
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGh5CHlYfH0pLTUgaGU
	oeSh5WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=IZeHV5nwfK9FD+HUb49b1V1rEZvtxAUk9s4x0HT9J42otH3QvjBOA4U1Rd1fEJWRapDL7FnKvm8Ea6OyfYLWfZ/4NN5fOhOXO/79+1g79eWUCE0MdYSF9xU27dI9NbMBS+UtE7k/3yiAOsItA0JPh2C45J4o/W18q88IUfqeGZk=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=egm+e+nXppcy49M0qG4fUM9IrRpHpwEQc+sCRuy3xLM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_182656_404497_88A69A56 
X-CRM114-Status: UNSURE (   8.22  )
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rebase after:
https://lore.kernel.org/linux-phy/20261114-b4-rockchip-usbdp-cleanup-part3-v17-0-1af5f566408e@collabora.com/

Boards may route the USBDP PHY DisplayPort lanes with inverted polarity.
Use the generic tx-polarity and tx-polarity-names properties from
phy-common-props.yaml to describe this, and program the corresponding
polarity inversion bit when configuring the DP PHY.

Verified on the RK3576 IOTEST board with full-size DP connector, 1080p
works fine. This board intentionally modifies the DP lane mux and polarity
to test both features. Relevant DTS configuration:

dp-con {
  compatible = "dp-connector";
  label = "DP OUT";
  type = "full-size";

  port {
    dp_con_in: endpoint {
      remote-endpoint = <&dp_out_con>;
    };
  };
};

&dp {
  pinctrl-0 = <&dpm0_pins>;
  pinctrl-names = "default";
  status = "okay";
};

&usbdp_phy {
  rockchip,dp-lane-mux = <1 0>;
  tx-polarity = <PHY_POL_INVERT>;
  tx-polarity-names = "dp";
  status = "okay";
};

Changes in v2:
- Address the Sashiko AI review comment that the custom
  rockchip,dp-lane-polarity-inverse property duplicates the generic
  tx-polarity/tx-polarity-names properties from phy-common-props.yaml:
  drop the vendor property and use the generic ones instead. (Sashiko)
- Reference phy-common-props.yaml from the USBDP PHY binding and use
  unevaluatedProperties to keep rejecting unknown properties.
- Parse the polarity with phy_get_manual_tx_polarity() and select
  PHY_COMMON_PROPS in Kconfig.

Damon Ding (2):
  dt-bindings: phy: rockchip: usbdp: Reference common PHY polarity
    properties
  phy: rockchip: usbdp: Support DP lane polarity inversion

 .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml      | 8 +++++++-
 drivers/phy/rockchip/Kconfig                             | 1 +
 drivers/phy/rockchip/phy-rockchip-usbdp.c                | 9 +++++++++
 3 files changed, 17 insertions(+), 1 deletion(-)

-- 
2.34.1


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
