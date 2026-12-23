Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A84606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 19:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2c8RTtGR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=amlVfonk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OhWtFJUVMYYQKGOIppfpatdd+Kndh2pEaaOpa9wX6iw=; b=2c8RTtGRGlj5D2eNMGREUrPGj1
	tiVDWl4DPtqwHVmSUub4me4AgM2YQArGiX3/wOTGajw6H11qN8GAXqMxWZxrHWkWMf6h0X9/v635Z
	XBxNhvi+YydKUv8CFC6WRiaD+O7aF0lc9ayI48EhA4YhqphiKpJsrbWLrdvyv17z3iD4/78d/J0IZ
	bB5fCt1lijCY99GBY5nlC7q/hd0b9q2Byw9u2IKz+FV7hsooyeN5iteTK1Nob0NayrTFkzKZeGdyV
	ZmOqo3Vb5qIt6rXCnp/Q3hPC+f1HSu7a0ZOXbVPU5h8BnHo+pO6WQpPF5Tah/KoeczJLqxBX0W0g0
	GGUda4pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRsW-0000000E22a-2JUK;
	Wed, 23 Dec 2026 19:20:00 +0000
Received: from sender6-op-o11.zoho.com ([165.173.180.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRsT-0000000E227-0ccj;
	Wed, 23 Dec 2026 19:19:58 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798053563; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=c+6NZNMCxik5wuzk0mSuD+2RVKVPvHughbg4rksn97YHTnBzxIuuzi6ERhntqZDU1owe2RhW135a/DZE9//D3L9/jAha5LKeM3Yh80dH7U3aCzhCmCYnejDb97uA7a5waAQ16UOHLtorqQ8Sn3OGsCqrKuLLZBuEsA7vGW5jj88=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798053563; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=HTSERdR/Sjzq6b+8vTdHG9WGZnlHYnczE2zfpt8QLgg=; 
	b=PCAj0sUf4q9vYts/u5ZO1zuzgCH+Zv3tyUPmBnbdSqEynnM9AYqQ0RaiNfYy3ua8e5I1xcwXgFHf8XpnMTL8BJlKN9NsVoAOE8ZZhNtir6NSK6XPtCxd8olyzYewoeKtsm5udDWah4uCQYip/EN3BocpXs7O+qJhycTblCdyAeg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=amlVfonkIRqAxnd4DHU8hZo4Z02TdOkYCSUP//3tdgJatx1krHrk1vThnQxzTtfd5lHhoVKy1v3r8LhYHyWoHiKcXOSzFXsOmXpLS0q61eQ0J+DdR3bbRXplmDBF4zRq6vvXSuCNk2rVpO/YHWH7J+iND4OD6bZ8f2wk3PvcQM8=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=HTSERdR/Sjzq6b+8vTdHG9WGZnlHYnczE2zfpt8QLgg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798053562274884.146771248266;
	Wed, 23 Dec 2026 11:19:22 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Joachim Eastwood <joachim.eastwood@gmail.com>
Subject: Re: [PATCH v2 1/4] drm/bridge: synopsys: dw-hdmi-qp: Propagate the bus format
 to the bridge input
Date: Wed, 23 Dec 2026 20:19:13 +0100
Message-ID: <Qt0DAMk-TSm8Erp95XdaDA@collabora.com>
In-Reply-To: <CAPSPb=sSLJLyg63U4X4W7Ar2HmF26-xmBeNfY9sCkj+g6DanWg@mail.gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
 <CAPSPb=sSLJLyg63U4X4W7Ar2HmF26-xmBeNfY9sCkj+g6DanWg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_111957_252928_18F749F3 
X-CRM114-Status: GOOD (  27.72  )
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
Cc: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>, dri-devel@lists.freedesktop.org, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Robert Foss <rfoss@kernel.org>, Andy Yan <andyshrk@163.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, linux-rockchip@lists.infradead.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Sandy Huang <hjc@rock-chips.com>, Alexey Charkov <alchark@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, 23 December 2026 19:53:24 Central European Standard Time Joachim Eastwood wrote:
> Hi Nicolas,
> 
> On Wed, 23 Dec 2026 at 18:07, Nicolas Frattaroli
> <nicolas.frattaroli@collabora.com> wrote:
> >
> > On Tuesday, 1 December 2026 17:34:41 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> > >
> > > Propagate the output format to the input, so the negotiated format is
> > > available no matter what follows the bridge.
> >
> > Why? Wouldn't the MEDIA_BUS_FMT_FIXED case already handle this case?
> 
> This is error I got without drm_atomic_helper_bridge_propagate_bus_fmt:
> 
> [drm:drm_atomic_helper_check_modeset] [CRTC:83:video_port0] needs all
> connectors, enable: y, active: y
> [drm:drm_atomic_add_affected_connectors] Adding all current connectors
> for [CRTC:83:video_port0] to 00000000bb6b4cd1
> [drm:drm_atomic_add_affected_planes] Adding all current planes for
> [CRTC:83:video_port0] to 00000000bb6b4cd1
> [drm:drm_atomic_add_encoder_bridges] Adding all bridges for
> [encoder:84:TMDS-84] to 00000000bb6b4cd1
> [drm:drm_atomic_get_private_obj_state] Added new private object
> 0000000065d096b1 state 00000000558f815d to 00000000bb6b4cd1
> [drm:drm_atomic_get_private_obj_state] Added new private object
> 00000000903ba0d9 state 00000000e0a09c87 to 00000000bb6b4cd1
> [drm:drm_atomic_bridge_chain_check] Found bridge chain ending with bus
> format 0x1018
> [drm:drm_atomic_helper_check_modeset] [ENCODER:84:TMDS-84] check failed
> [drm:drm_atomic_check_only] atomic driver check for 00000000bb6b4cd1 failed: -22

Yeah your patch seems suspicious. The bridge chain ends in RGB10, its bus
input format will be MEDIA_BUS_FMT_FIXED, so dw_hdmi_qp_rockchip_get_vop_format
will return output_bus_cfg.format which should be RGB10 which is then handled
in the switch case, so it's not that -EINVAL being triggered.

Unless someone actually finds an explanation and can justify why this would
be broken I'd rather not have this patch.

> [drm:drm_atomic_commit_default_clear] Clearing atomic state 00000000bb6b4cd1
> [drm:__drm_atomic_commit_free] Freeing atomic state 00000000bb6b4cd1
> 
> Note that the HDMI failure on the H96 has been resolved by fiddling the pinctrl
> settings. See [1].
> 
> So if you think these patches for dw-hdmi-qp is useless, please don't spend any
> time on. I know the drm maintainers are swamped with patches already.
> 
> [1] https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html
> 
> best regards,
> Joachim Eastwood
> 
> 
> 
> > > There is no functional
> > > change when dw-hdmi-qp is the last bridge, as the glue already uses the
> > > output format in that case.
> > >
> > > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > > ---
> > >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > > index 9842209288369..eed249aca1e23 100644
> > > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > > @@ -1026,6 +1026,7 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> > >
> > >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> > >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> > > +     .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> > >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> > >       .atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
> > >       .atomic_create_state = drm_atomic_helper_bridge_create_state,
> > >
> > >
> >
> >
> >
> >
> 





_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
