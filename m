Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F061606A31F
	for <linux-rockchip@archiver.kernel.org>; Sat,  2 Jan 2027 12:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DnQi/yYi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MnaVyFtC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Anrsmpv2l1ZTh7hOuY+t7maAB32lD6iZZ1I1qAUtjmk=; b=DnQi/yYiwIqCul2M5GfyO1kPQ4
	L/5BEXu2rSoGFW+xIDOONO8/m5oxWXbaJeS3gzfFABNBhOiiodtWhocCbvD/VsDwZXojm4DSjMTO+
	jMEh0Y5rNpBnJpkdiYBpSQfTTyhOnSsEZNCnIpvFntTQ9qaZkHIevfmGI5n2KPz6tV9vuwC4llcvC
	0gIPcCTGjoDZVbqZqfPs0+AwP/MqQJRaUuHU+Uw9rTT17DopKJRDxIYhRaSzTKkE6UcchCtxOmR7V
	h0w+v/3SVmEAidDts01urHYKarEVHr2jQY8gURhgogPnx5fQc/yEzdQXhVqoZidRf4wNgvDhuIxlN
	hWk0XD6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxoG-00000002US6-2C9J;
	Sat, 02 Jan 2027 12:02:08 +0000
Received: from mail-m60107.netease.com ([210.79.60.107])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxoC-00000002URK-3ge9;
	Sat, 02 Jan 2027 12:02:07 +0000
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7300d1743;
	Sat, 2 Jan 2027 20:01:59 +0800 (GMT+08:00)
Message-ID: <0a2e78c1-f6ae-4c15-8890-f217461f09f2@rock-chips.com>
Date: Sat, 2 Jan 2027 20:01:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] dt-bindings: phy: rockchip: usbdp: Reference
 common PHY polarity properties
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Sandy Huang <hjc@rock-chips.com>,
 Zhang Yubing <yubing.zhang@rock-chips.com>,
 Frank Wang <frank.wang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20270102022628.832120-1-damon.ding@rock-chips.com>
 <20270102022628.832120-2-damon.ding@rock-chips.com>
 <20270102-rare-agile-mosquito-e3fe3d@quoll>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20270102-rare-agile-mosquito-e3fe3d@quoll>
X-HM-Tid: 0aa2d64730ba03a8kunmd7a0aefd2049c9
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSB5IVh4YGR8dGhpKHxlOGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=MnaVyFtCXoN9GlhSudCenVTKN7rmbalibDjnQ1T0mh9iYRKznRhcu21keVelXqJEvYNBHBr/Mpf3CGnSvTZm21f6Ft/RFAjwAwAJJOmYo3o2EQFWHnnKG6weL4uhBYumUDJAczCzcNUilG1dWbIkxzyTQvdul4FjbLl48biQCJY=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=IMuyLiZ6CmDkHf+w5AWJ2bU0JH350owINJI9NdV2yjc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_040205_575245_C7DA7945 
X-CRM114-Status: GOOD (  17.19  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

On 1/2/2027 5:56 PM, Krzysztof Kozlowski wrote:
> On Sat, Jan 02, 2027 at 10:26:27AM +0800, Damon Ding wrote:
>> Reference phy-common-props.yaml so boards can describe DisplayPort TX
>> lane polarity using the generic tx-polarity and tx-polarity-names
>> properties.
> 
> But why? What exactly in the hardware are you describing? Does your
> hardware simply change the lanes instead?
> 

On this custom board, the routing from SoC TX to full-size DP connector
is:

SoC PHY TX       Full-size DP Connector
Lane0 TX+   ->   Lane1 RX-
Lane0 TX-   ->   Lane1 RX+
Lane1 TX+   ->   Lane0 RX-
Lane1 TX-   ->   Lane0 RX+

This design intentionally combines lane swap and P/N inversion to
validate both features at the same time.

>>
>> Use unevaluatedProperties: false so properties from the referenced
>> schema are accepted while unknown properties remain rejected, and
>> update the example accordingly.
> 
> Don't paste LLM reasoning here.
> 

Will drop in v3.

>>
>> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
>>
>> ---
>>
>> Changes in v2:
>> - Replace the vendor-specific rockchip,dp-lane-polarity-inverse
>>    property with the generic tx-polarity/tx-polarity-names properties
>>    by referencing phy-common-props.yaml. (Sashiko)
>> - Switch additionalProperties to unevaluatedProperties so properties
>>    provided by the referenced schema are allowed while unknown
>>    properties are still rejected.
>> - Update the example to include phy.h and use
>>    tx-polarity/tx-polarity-names.
>> ---
>>   .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml       | 8 +++++++-
>>   1 file changed, 7 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> index 89efaf005a7b..5595582b43b6 100644
>> --- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> +++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> @@ -10,6 +10,9 @@ maintainers:
>>     - Frank Wang <frank.wang@rock-chips.com>
>>     - Zhang Yubing <yubing.zhang@rock-chips.com>
>>   
>> +allOf:
>> +  - $ref: /schemas/phy/phy-common-props.yaml#
>> +
>>   properties:
>>     compatible:
>>       enum:
>> @@ -147,11 +150,12 @@ required:
>>     - reset-names
>>     - "#phy-cells"
>>   
>> -additionalProperties: false
>> +unevaluatedProperties: false
> 
> Your device does not allow rx polarity, so this should stay as was and
> list only applicable properties with :true.
> 

Yes, will fix in the next version.

>>   
>>   examples:
>>     - |
>>       #include <dt-bindings/clock/rockchip,rk3588-cru.h>
>> +    #include <dt-bindings/phy/phy.h>
>>       #include <dt-bindings/reset/rockchip,rk3588-cru.h>
>>   
>>       usbdp_phy0: phy@fed80000 {
>> @@ -173,4 +177,6 @@ examples:
>>         rockchip,usb-grf = <&usb_grf>;
>>         rockchip,usbdpphy-grf = <&usbdpphy0_grf>;
>>         rockchip,vo-grf = <&vo0_grf>;
>> +      tx-polarity = <PHY_POL_INVERT>;
>> +      tx-polarity-names = "dp";
>>       };
>> -- 
>> 2.34.1
>>
> 
> 

Best regards,
Damon


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
