Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071FD606A31A
	for <linux-rockchip@archiver.kernel.org>; Fri, 11 Dec 2026 01:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wBJKyURz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=DC5oT2+B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:MIME-Version:
	Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9SEFRtcXCdNkCBzXgEyiJrTsCOgy0QgRiPIUJeEwVTI=; b=wBJKyURzF5JiFS5KPbMaGNtVgz
	a58IPJci2alcnzCGEZ6Tx2UoanyPKhonbfxLQKjqhSQtyQnCrW28cWxabKsJVWHqILr1ZY6VA/qB1
	rqLbEvB5YQlUMKrT8CLm6zREbS8ePTMjeUzdVJR++M5/Tm0NnTtXCgHzCRbdvgm3Jw9hLCAGTa8Nj
	iPNXf4c0rMESzLoxyWXfmfZzLw/Axp+a49BNV4WjtzaM2Fsgj0p/O78Q7pkcszo4MOKaDxhk5fKOw
	+UoBFHkH1CsRhqNevOOLZKobyak3MRLz+NUCH03yZSVPagNaJugDk0+WleWv17MFuQKWMLjA5Z83u
	hwLpr7PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpSj-0000000H0TD-05OA;
	Fri, 11 Dec 2026 01:30:17 +0000
Received: from mail-m128189.netease.com ([103.209.128.189])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpSf-0000000H0RP-3xc2;
	Fri, 11 Dec 2026 01:30:16 +0000
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 708436089;
	Fri, 11 Dec 2026 09:30:08 +0800 (GMT+08:00)
Message-ID: <38b05233-2694-4f6a-a40d-aba4a09aa907@rock-chips.com>
Date: Fri, 11 Dec 2026 09:30:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller
To: "Rob Herring (Arm)" <robh@kernel.org>
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-2-damon.ding@rock-chips.com>
 <179691238994.3053604.12460640284617696113.robh@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <179691238994.3053604.12460640284617696113.robh@kernel.org>
X-HM-Tid: 0aa262b8d01e03a8kunme22a254618c2b6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHR1JVkJNGkhKGRhPGEwaHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=DC5oT2+Bhr6wvo1RrS3ADZGHh0e7qcbSoHzEf7mx8M+v7hM98Pp/xT8ib3FPhbYMJQi4dbL/gcPDZjAbcnp68Hpw0icbH/8wWEEXgKarJhMyqOhNZGnoZD/iWVKDs6kjH7mjtQguPjEl6aT0ATctet1/SiqrLbuuWw6CFzs5mzw=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=Zi0EXHBJUxt68YjmdRIdi3Cy8ShtBbRI8u3h0Bub9ys=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_173014_551005_D541BBFC 
X-CRM114-Status: GOOD (  24.82  )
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
Cc: Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, linux-iio@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, Detlev Casanova <detlev.casanova@collabora.com>, Lee Jones <lee@kernel.org>, Sebastian Reichel <sebastian.reichel@collabora.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Amin Gattout <amin.gattout@gmail.com>, mfd@lists.linux.dev, Alexey Charkov <alchark@flipper.net>, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Michael Riesch <michael.riesch@collabora.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, William Breathitt Gray <wbg@kernel.org>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/2026 10:20 PM, Rob Herring (Arm) wrote:
> 
> On Thu, 10 Dec 2026 18:01:27 +0800, Damon Ding wrote:
>> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
>> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
>> several new features, and consequently differs in its bindings.
>>
>> The PWMv4 hardware is a multi-function block: PWM generation, capture
>> and other functions share the same register range, clocks and
>> interrupt. Model the shared resources in the controller node; only one
>> function may be active per channel at a time, selected by the
>> "rockchip,pwm-mode" property.
>>
>> The controller can use the "pwm", "osc" or "rc" clock as its working
>> clock. And the interrupt is used to signal events of the individual
>> functions, such as the end of a capture.
>>
>> Also add a MAINTAINERS entry for the Rockchip PWM subsystem, which
>> takes over maintainership of the existing pwm-rockchip driver and its
>> binding.
>>
>> Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
>>
>> ---
>>
>> Changes in v6:
>> - Model the PWMv4 block as a multi-function controller node with
>>    function child nodes instead of a single PWM controller node.
>> - Add child bindings for the PWM generation and capture functions.
>> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
>>    "ROCKCHIP PWM".
>> - Describe the clocks as controller working clocks, and select the
>>    source statically via "rockchip,clk-src".
>> - Drop the Reviewed-by tags, as the binding was substantially reworked.
>>
>> Changes in v7:
>> - Drop the function child nodes and add "rockchip,pwm-mode" to select
>>    the channel function out of the six hardware functions (default PWM
>>    generation). "#pwm-cells" is tied to the PWM mode in the schema.
>> - Drop the now unnecessary #address-cells and #size-cells properties.
>>    (Sashiko)
>> - Describe the hardware only and reference pinctrl-consumer.yaml, as
>>    the channel node carries the pinctrl of the active function.
>>    (Sashiko)
>> - Move rockchip,clk-src after the standard properties. (Sashiko)
>> - Add the pwm-rockchip.yaml to the MAINTAINERS entry, and add the
>>    remaining files to it together with the patches introducing them.
>>    (Sashiko)
>> - Drop Nicolas from the maintainers of the new binding and the
>>    MAINTAINERS entry; he is welcome to be added back if he wants to
>>    continue maintaining Rockchip PWM.
>> ---
>>   .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 147 ++++++++++++++++++
>>   MAINTAINERS                                   |  10 ++
>>   2 files changed, 157 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>>
> 
> My bot found errors running 'make dt_binding_check' on your patch:
> 
> yamllint warnings/errors:
> ./Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml:91:31: [warning] too few spaces after comma (commas)
> 
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.example.dtb: pwm@2add0000 (rockchip,rk3576-pwm): "#pwm-cells" is a required property
> 	from schema $id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml
> 

Got it. Will fix in v8.

Best regards,
Damon

> doc reference errors (make refcheckdocs):
> 
> See https://patchwork.kernel.org/project/devicetree/patch/20261210100131.2726134-2-damon.ding@rock-chips.com
> 
> The base for the series is generally the latest rc1. A different dependency
> should be noted in *this* patch.
> 
> If you already ran 'make dt_binding_check' and didn't see the above
> error(s), then make sure 'yamllint' is installed and dt-schema is up to
> date:
> 
> pip3 install dtschema --upgrade
> 
> Please check and re-submit after running the above command yourself. Note
> that DT_SCHEMA_FILES can be set to your schema file to speed up checking
> your schema. However, it must be unset to test all examples with your schema.
> 
> 
> 


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
