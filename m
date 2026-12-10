Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE97606A31A
	for <linux-rockchip@archiver.kernel.org>; Thu, 10 Dec 2026 21:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zTenNzNq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lLmybx9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=01e54wFXOuakcVqSW6P5NPHyoUsMH6dmjGVWTAJUpDg=; b=zTenNzNqXkeh4pqE21AS1y0GwZ
	gbqoHc1454ZCrF3jNiHYrvxqiHOIg6jphEyClArc35jL+2tAJsD7LZoLIui4lWtDkjL/XXXWhZrOC
	DDAmhM/dkErzx1ITmkG8vWLMykf9mnb82S9AUfn7wsGr96qyI8ypGdMtKSCqdoLuOCR2dc4WpP/uZ
	IbWtka+FJboKVKb1ZyQ05SkCxO7dYGKuNpv1NFSoJhUV4Hex6J9EAnRlBthQJO4cd2tX9nO3NAqln
	08lMsFTBehLFWVTTqVYsZUq6Zl7DU1/z9ZTtmzHvN4RQP2HH28Q+5rUAr3t99gsd9YNPtmRg+jen/
	Q3QE1xow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbm5T-0000000Gkey-2TuM;
	Thu, 10 Dec 2026 21:54:03 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbm5L-0000000GkeT-0zb0
	for linux-rockchip@lists.infradead.org;
	Thu, 10 Dec 2026 21:54:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796939632;
	bh=HlDUXqTe/yO2neGByDiV5ZhpgWaEGMdjlw6BgI/zico=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lLmybx9MFPscZObPxURtBAQfAM7Kbi6XG2uYhOI7w9ZCW3EZ6chO6CaivgvS1FW/+
	 biZNxz2qeygFv1fd4xhHCBISl/i75QK1IrJ0F1k2wlyzRdfArYfLhrTQQj99w4nXb0
	 7lmcnUagQaji4rmdE7Yfxk4HsEW5IssFdSBzpSen3ihmfygbD60eSsXwzu+tCXUvxd
	 wJIMoTKFVt1sb3rcn6vUj9kaIFqaKgo1dh4I/Zi2cmdfZQsCHcvy/ePTLIlkWvWqwY
	 VQHz5wevm6kxJvDiUUhVsbUe/eRjasZufUMJeJ3N0F49T5seWpfDIRJHCAZvoZbcXe
	 x1u5fvaIFifGA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 36A0317E0183;
	Thu, 10 Dec 2026 22:53:51 +0100 (CET)
Message-ID: <d6313f5c-5e5c-4194-9f1c-4590fa2106a1@collabora.com>
Date: Thu, 10 Dec 2026 23:53:50 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8] drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks
 with PHY enable/disable
To: Frank Zhang <rmxpzlb@gmail.com>, hjc@rock-chips.com, heiko@sntech.de,
 andyshrk@163.com, andrzej.hajda@intel.com, neil.armstrong@linaro.org,
 rfoss@kernel.org, Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 luca.ceresoli@bootlin.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 royalnet026@gmail.com, me@timsurber.de
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, stable@vger.kernel.org
References: <20261207102634.179537-1-rmxpzlb@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261207102634.179537-1-rmxpzlb@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_135355_480600_82DAEC6B 
X-CRM114-Status: GOOD (  21.33  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 12:26 PM, Frank Zhang wrote:
> The following panic was observed during system reboot, it can also be
> triggered by the following sequences:
> 
> - Disable the HDMI drm display, open and close the HDMI PCM device.
> - Enable the HDMI drm display and start audio stream on the HDMI PCM
>   device, then switch the HDMI drm display to disable, stop and close
>   audio stream.

I don't think the first trigger case is valid anymore, at least I wasn't able to
reproduce since fd0141d1a8a2 ("drm/bridge: synopsys: Add audio support for
dw-hdmi-qp").  Please confirm and drop it from the list.

[...]

> Use `tmds_char_rate` as PHY state indicator, and use mutex lock to
> serialize PHY state transitions with HDMI audio callbacks, ensuring
> registers are only accessed while the PHY is enabled.
> 
> Fixes: fd0141d1a8a2 ("drm/bridge: synopsys: Add audio support for dw-hdmi-qp")

Backporting is not possible without picking the dependent commit, so maybe add

Depends-on: 247695b19afc ("drm/bridge: dw-hdmi-qp: Return -EOPNOTSUPP in HDMI audio functions")

Note this is not an official kernel trailer, though it has been used occasionally
for quite some time.

Probably a better alternative would be to append the info to the Cc line:

Cc: stable@vger.kernel.org # 247695b19afc ("drm/bridge: dw-hdmi-qp: Return -EOPNOTSUPP in HDMI audio functions")

Also drop the empty lines between the trailers.

> Cc: stable@vger.kernel.org
> 
> Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5 Plus (RK3588)
> Tested-by: Tim Surber <me@timsurber.de> # FriendlyElec CM3588 NAS (RK3588)

Normally you should consider removing previous T-b/R-b tags when non-trivial
changes were implied.  Also, when doing this, document it in the changelog and
request a new round of testing/reviews.

The code changes LGTM - there are still a few nitpicks below.  With all those
addressed, you may add:

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

I was able to verify this using the 2nd reproducer, hence:

Tested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com> # Radxa ROCK 5B (RK3588)

[...]

> @@ -82,7 +82,10 @@ struct dw_hdmi_qp {
>  	struct regmap *regm;
>  	int main_irq;
>  
> -	/* Guards curr_conn between atomic hooks and HPD notify readers */
> +	/*
> +	 * Guards curr_conn between atomic hooks and HPD notify readers
> +	 * Guards tmds_char_rate between atomic enable/disable and audio callbacks
> +	 */

Please make it a single sentence, e.g.:

    /*
     * Guards curr_conn and tmds_char_rate, which are updated by the atomic
     * hooks and read from the HPD notify and HDMI audio paths.
     */

>  	struct mutex mutex;
>  	struct drm_connector *curr_conn;
>  	unsigned long tmds_char_rate;

[...]

> @@ -578,12 +583,13 @@ static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
>  		dev_dbg(hdmi->dev, "%s mode=DVI\n", __func__);
>  	}
>  
> -	drm_connector_get(connector);
> -	scoped_guard(mutex, &hdmi->mutex)
> -		hdmi->curr_conn = connector;
> -
>  	hdmi->phy.ops->init(hdmi, hdmi->phy.data);
>  
> +	drm_connector_get(connector);
> +	scoped_guard(mutex, &hdmi->mutex) {
> +		hdmi->curr_conn = connector;
> +		hdmi->tmds_char_rate = (op_mode ? 0 : conn_state->hdmi.tmds_char_rate);

hdmi->tmds_char_rate is expected to be 0 here, so this would make it a bit more
readable:

    if (!op_mode)
        hdmi->tmds_char_rate = conn_state->hdmi.tmds_char_rate;

> +	}

Insert a new line here.

>  	dw_hdmi_qp_mod(hdmi, HDCP2_BYPASS, HDCP2_BYPASS, HDCP2LOGIC_CONFIG0);
>  	dw_hdmi_qp_mod(hdmi, op_mode, OPMODE_DVI, LINK_CONFIG0);

Cristian

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
