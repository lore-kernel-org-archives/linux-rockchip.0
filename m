Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98DB606A32C
	for <linux-rockchip@archiver.kernel.org>; Thu, 17 Dec 2026 14:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k8iVY+bk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lb1lO1tW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JbuTtszpE7MvJ3ZND7sG2ntLl0yR4kSGcUiim4QXQ6Q=; b=k8iVY+bkPzepfa33t69dvAKOB3
	+r5KeXauKdY+u9yaFbcrTRJOA5H8/zG/5jHQM7v42lQEospDeFYoGR5280DSGr9qDrSjrytkvDEXN
	B2mqRS97b6wXpht9PA3BIjmCWvHGTKo85UJ5lJiD6F+Tp3Zc0K+/oP/RokYbygdXuoK4T0q1mvdDq
	aJSheP22q4IP9dJYvbGzyMAt1X34GV1KqV0cnzmodkK426q2/5DHQE89cH+jHUYXfkeWIleksR2kS
	Ujuucm4cAmFKfOqDWt2POJOwoni3hvNWLnH4IL20VgL1AERPKuR0TeJke1tt8waEBwiZpreLMVXC8
	WYh+JttA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCEz-0000000H0Cu-2ivc;
	Thu, 17 Dec 2026 14:13:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCEy-0000000H0CG-3TIg;
	Thu, 17 Dec 2026 14:13:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BAA443833;
	Thu, 17 Dec 2026 14:13:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4171F00936;
	Thu, 17 Dec 2026 14:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516832;
	bh=BeStqUpybOQEWf9m4iv5Wtm19YI7yDCCpdEivwl8u0k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lb1lO1tWctXop/9vcR3zcwB/ILfMjK6/R5Ex3K8S1YxJ5bTb67hVuSgbWSnFzYLy+
	 FEDjooTBNMd7k1DQTEoVPLeicbEq+E+4pVaHc9NINS3zCO3arwWFGfgZsMGpjob/qe
	 CiIJQjglAXIY55C2G2lGYkF8NVPBbqSrFF2L1eHZjsx4/kpiycPYGKNRJISpLomq8q
	 kfSehZZgLIJ+oRT1ka5bqej/kzMtReQLtMpoxSs/i56gwvHRVLat1g+Jba7DaD2AHK
	 gVxR8V4eHB7QzwgLAewH2MagP5GiNkkWnhQoWzB0E1U5RBZ553I4BSmlNXmTSpQnUE
	 JArd0boCcaMVg==
Date: Thu, 17 Dec 2026 08:13:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v9 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller
Message-ID: <179751683023.3790388.1160812709136640616.robh@kernel.org>
References: <20261215121235.3176738-1-damon.ding@rock-chips.com>
 <20261215121235.3176738-2-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215121235.3176738-2-damon.ding@rock-chips.com>
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-pwm@vger.kernel.org, linux-iio@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>, Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>, Detlev Casanova <detlev.casanova@collabora.com>, Lee Jones <lee@kernel.org>, Sebastian Reichel <sebastian.reichel@collabora.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Amin Gattout <amin.gattout@gmail.com>, mfd@lists.linux.dev, Alexey Charkov <alchark@flipper.net>, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Michael Riesch <michael.riesch@collabora.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, William Breathitt Gray <wbg@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 15 Dec 2026 20:12:31 +0800, Damon Ding wrote:
> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
> several new features, and consequently differs in its bindings.
> 
> The PWMv4 hardware is a multi-function block: PWM generation, capture
> and other functions share the same register range, clocks and
> interrupt. Model the shared resources in the controller node; only one
> function may be active per channel at a time, selected by the
> "rockchip,pwm-mode" property.
> 
> The controller can use the "pwm", "osc" or "rc" clock as its working
> clock. And the interrupt is used to signal events of the individual
> functions, such as the end of a capture.
> 
> Also add a MAINTAINERS entry for the Rockchip PWM subsystem, which
> takes over maintainership of the existing pwm-rockchip driver and its
> binding.
> 
> Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> 
> ---
> 
> Changes in v9:
> - Align the "#pwm-cells" description with the schema: the property is
>   required for the PWM function but not forbidden for the other modes.
>   (Sashiko)
> 
> Changes in v8:
> - Simplify the "#pwm-cells" constraint to require it only when the
>   "rockchip,pwm-mode" property is absent or "pwm", instead of
>   forbidding it for the other modes. (Rob)
> - Put pinctrl-0 before pinctrl-names to satisfy dt-check-style.
>   (Sashiko)
> 
> Changes in v7:
> - Drop the function child nodes and add "rockchip,pwm-mode" to select
>   the channel function out of the six hardware functions (default PWM
>   generation). "#pwm-cells" is tied to the PWM mode in the schema.
> - Drop the now unnecessary #address-cells and #size-cells properties.
>   (Sashiko)
> - Describe the hardware only and reference pinctrl-consumer.yaml, as
>   the channel node carries the pinctrl of the active function.
>   (Sashiko)
> - Move rockchip,clk-src after the standard properties. (Sashiko)
> - Add the pwm-rockchip.yaml to the MAINTAINERS entry, and add the
>   remaining files to it together with the patches introducing them.
>   (Sashiko)
> - Drop Nicolas from the maintainers of the new binding and the
>   MAINTAINERS entry; he is welcome to be added back if he wants to
>   continue maintaining Rockchip PWM.
> 
> Changes in v6:
> - Model the PWMv4 block as a multi-function controller node with
>   function child nodes instead of a single PWM controller node.
> - Add child bindings for the PWM generation and capture functions.
> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
>   "ROCKCHIP PWM".
> - Describe the clocks as controller working clocks, and select the
>   source statically via "rockchip,clk-src".
> - Drop the Reviewed-by tags, as the binding was substantially reworked.
> ---
>  .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 121 ++++++++++++++++++
>  MAINTAINERS                                   |  10 ++
>  2 files changed, 131 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
