Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E23606A31A
	for <linux-rockchip@archiver.kernel.org>; Wed, 23 Dec 2026 18:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uMdZ7cDb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWw4zlRS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PlBofQelpci7r0m7Oj12iWYhdlMPLOJ9GKBicVcUawc=; b=uMdZ7cDb1gtwqnqDApv8VNpJUx
	gmVcxN1Y6gR2eGXVpXsZ68zzCiUit8T9Y+1VYlgOHLaZP14uiVLAjufTUIUXdvEyKY0to8K9uEaad
	H30otE+wfp1RDc42YgoZnLjWt8Ad4CVCGmWHRnN26P8+SDQ3gjrwzNkF5cDPfTamvddurctegAYIl
	hW33jkf3kkFqJpem9zmADYgWLW/PdaMEPY2fheqzS9be5/M3TsSZgUWA7wdYaoIjqY8tlwSd5jKGQ
	QyDU4MkQYI4/hUAGMQf8H7TOjHj8kx1bw6ONflMWYmgM+obKl5q26YeUnpnSC5z+fsUEdYxlXoE9o
	DyilqoKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRU1-0000000E0qB-3dLd;
	Wed, 23 Dec 2026 18:54:41 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRTV-0000000E0lq-2qwa
	for linux-rockchip@lists.infradead.org;
	Wed, 23 Dec 2026 18:54:14 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1857480b3a.0
        for <linux-rockchip@lists.infradead.org>; Wed, 23 Dec 2026 10:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798052049; cv=none;
        d=google.com; s=arc-20260327;
        b=mXAcfoT78iPfKTF3+Ypkyd1H7/VTOxL/kRBgY6WM5UrIx0UX4OjTBI4Ff+tMRik2fN
         gz1RkUJ9zFq8D9reeFVy9D5/3iDFi1N8MU3O+/jvU/aVq6Br7g50CagvfYtKZRrTcOIg
         o7kSsAC6V4jDR8omdmbhiPULy0a9pxlcz985a7/NfEvF/lqwrLp4E9zpxHVmlER315qG
         kDggwHC5+zYxh45WxxW4vkKMYXC8V4t2mBOHpW0M79+BiuwxPjugSrQEGDfzvTgtY/Vc
         4GW8qqbZEXUnc+PGIhC9fCddVCWRRtPU7yVXVZles1Th3RHoGPe7OsWkTGmjS8FNF7vt
         CQ/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
        fh=q9RR32Wo+eX5LhaVdtcxqgWEvMTyr/as4rFEQMCI/Zs=;
        b=mJFv+8t8DNBVvfSVtGnhV5KrMy1f76FAITVaHT9V1Ij2rs4iwJx8IgWLejgX0TDQEb
         XOyxeUyzIqB90CMEgj10Yr58H7vpsedb3s8g7BBEeLTyE8DVo4/ksi+IkwzNG4nCtwum
         BH0egPr/uYkIYXgxH/KMOW4y5cTj8jMTLej5CXZ3I981AvlzEk0D4jvgOyMdu6ghUMpT
         8bc0UbVQ6vvyIZc6beXph3UQJvtGOL5DOf46tX4YDH2T1TT5mj7PkjiW0BMXfxTDKkRq
         +ZpU26YfEa5bUKtvbYCErY3s/JVP9+erfYcNKZf1A7w6FhDbDErmPz+RLa+TpXJgJkWW
         LLtA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052049; x=1798656849; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
        b=jWw4zlRSTIHcSQURTD+jjLscNBBTPbmxDUPfjS043zUWS1HtF9JfmMi484YC3cbc8e
         uPJjBYFdZPd09EH1238dJIhChwEvIurIMyiXfNq0HqnNhkiwawzpmpNhOUg+YDOEiudX
         B0YKoiBKTvo++6CpumgZKeWcrQZqcozU5QQWoxOdKqji5CAvn4n0yW/NbsQtW/H3Idma
         LstsJcGE1jnUC7XtaRgQCkKHq9r6FUpWXn4cOpZ770dLKEhdoKdDFV5eicrcd8byk/Wo
         rTOJXOwaTAM3ojsTgflgGEOPkcfnWsKQi1/B2vH7jOgDLCI2JxIEfWCRWkMKZzaubiSF
         NWrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052049; x=1798656849;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5JqbFOkGR2s5hKNCPjy0kS+uPnSVvlK6FrKa69Rxo20=;
        b=PJSYXEsEPhBnzRGUCLz4QZj7xMxzmD83VsraDE+ZrDww/1TyPb8+r8QUvWMTEocEQk
         69q1T3CFBSt/wn1OIA2G87F4QbXuagjovZcIdSfxaPVq7S24ZgFL2sPz3g/ZsAREzbeB
         /TbVtf+JY4OVKYo3XWWLUb02idthUcQbqa9zM8XtjBz4id9exIVaN12IlZ/d/lY6ss3V
         HVLOrWGVKu3gSYmDG1zxGOUzSwc0pjMnnVFm4zUWrcG0IPJx1ZfmWvq2rneP9tAJDICt
         V8hF23Tf2Wj02d4/xCWxjH9QUcsCJex78JLKv7vGv4Mv2O492eQsUnZTAjHrJsuG0JHx
         IKQw==
X-Forwarded-Encrypted: i=1; AL+hErHkzEKBZBFACTj1dfNJnehFfP4c8dcWjpwJPGrkNH/H80PzJXxkU5ZzpCf8hKbS+4OoEE8IT767fVJrl2h9IA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGCRX/3rWdFqq4LxiEA0UPEHKWjVLUEoHARscaWStsrzkeb5hFs
	8ANPc47ASHq2sDa/j961kO4w6fxG2WPe4HpUbQi9yF2KFbcuR2/xARqhVB93BwSgAbPpJ5xzdoa
	syZKvIarsqJdpqxl2xKgEKFQ2d2h30Zw=
X-Gm-Gg: AZFdTZcfrvcTg+EPpEiuzFy6r8UFoWwII7unZixpPou0m12v4YZSrJ/DjDa1wsemhYR
	io+5ICWk+ZgF8ggZ6BR8NLRPCsF71N/Px9o3kLTu2Q7AofwSSOrGE4kjEol7pyOrEewbM26IB11
	O2gzGLkOc4iXR7irPyBEuXOeJmuLUSpJUqSziXpjwjc9+1WJ3lFwwWHdGanC2QEQquRSXD2Oyfj
	H72n0HyT+bOSBaLgyiT5dDFPTahIfmMZiqxTbuCLEwaRQO7xUrwgaIuLVH2zjfIefxxhsZaWmWG
	EY0oWSHmXSAXVWQ9Vg58/eZxwh3OGsA5o2YAAmvxnK7t1T9FADNpvX95RWHkRfzy/PDHjOd7dMl
	jx6VqxcviNYYSZK4EOvuAJFcK8G36EM2zNaD+ElPkA29mhWn2O+ga5eDdhETd646tlRYa6qCP/u
	vbKjHBMkWFiG6/uJUE8oPfmy2pW2E+IYfwnYGpVBkGRJyxYio6iU8tS8/iFfgYhjcZC3aFklOIE
	Pi153wzfISBVhqjTy6x5MvDDYY7hcz2PpellQ==
X-Received: by 2002:aa7:8885:0:b0:8f2:453b:5b72 with SMTP id
 d2e1a72fcca58-8f274e05239mr5344379b3a.42.1798052048960; Wed, 23 Dec 2026
 10:54:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-2-a00c3e230898@gmail.com> <2ipmidVaTPeMzhICxvxcVA@collabora.com>
In-Reply-To: <2ipmidVaTPeMzhICxvxcVA@collabora.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 23 Dec 2026 19:53:57 +0100
X-Gm-Features: Aa3M54q_XuJwDN9LGGD8iWOTrSMt2qvzaxxypLBkb8icvqZRvIDzRQbGm0ek1R4
Message-ID: <CAPSPb=sj1Eyhr-eXvbiHNaGLvqfN4SsYHas6isQ_uM9TL9nELA@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] drm/bridge: synopsys: dw-hdmi-qp: Attach the next
 bridge in the chain
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_105412_805160_A2CDF107 
X-CRM114-Status: GOOD (  33.49  )
X-Spam-Score: -1.1 (-)
X-BeenThere: linux-rockchip@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Upstream kernel work for Rockchip platforms <linux-rockchip.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-rockchip/>
List-Post: <mailto:linux-rockchip@lists.infradead.org>
List-Help: <mailto:linux-rockchip-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-rockchip>,
 <mailto:linux-rockchip-request@lists.infradead.org?subject=subscribe>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, dri-devel@lists.freedesktop.org, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Robert Foss <rfoss@kernel.org>, Andy Yan <andyshrk@163.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, linux-rockchip@lists.infradead.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Sandy Huang <hjc@rock-chips.com>, Alexey Charkov <alchark@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "Linux-rockchip" <linux-rockchip-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

On Wed, 23 Dec 2026 at 18:26, Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Tuesday, 1 December 2026 17:34:42 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Implement the drm_bridge_funcs attach function so dw-hdmi-qp will attach
> > to the next bridge in the chain. This will allow the properties on the
> > next bridge be used. In the case of hdmi-connector this will make
> > properties like ddc-i2c-bus and hpd-gpios can override the on-chip
> > functions in dw-hdmi-qp.
> >
> > Select DRM_DISPLAY_CONNECTOR to ensure the functionality is present.
> >
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  drivers/gpu/drm/bridge/synopsys/Kconfig      |  1 +
> >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 30 ++++++++++++++++++++++++++++
> >  2 files changed, 31 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/bridge/synopsys/Kconfig b/drivers/gpu/drm/bridge/synopsys/Kconfig
> > index a46df7583bcf9..16360325c50fb 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/Kconfig
> > +++ b/drivers/gpu/drm/bridge/synopsys/Kconfig
> > @@ -55,6 +55,7 @@ config DRM_DW_HDMI_CEC
> >
> >  config DRM_DW_HDMI_QP
> >       tristate
> > +     select DRM_DISPLAY_CONNECTOR
> >       select DRM_DISPLAY_HDMI_HELPER
> >       select DRM_DISPLAY_HDMI_STATE_HELPER
> >       select DRM_DISPLAY_HELPER
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > index eed249aca1e23..200229e5d9afc 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > @@ -16,6 +16,7 @@
> >  #include <linux/module.h>
> >  #include <linux/mutex.h>
> >  #include <linux/of.h>
> > +#include <linux/of_graph.h>
> >
> >  #include <drm/bridge/dw_hdmi_qp.h>
> >  #include <drm/display/drm_hdmi_helper.h>
> > @@ -39,6 +40,9 @@
> >  #define DDC_CI_ADDR          0x37
> >  #define DDC_SEGMENT_ADDR     0x30
> >
> > +/* OF graph port carrying the output towards the HDMI connector */
> > +#define DW_HDMI_QP_OUTPUT_PORT       1
> > +
> >  struct dw_hdmi_qp_i2c {
> >       struct i2c_adapter      adap;
> >
> > @@ -1024,7 +1028,33 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> >               hdmi->phy.ops->disable_hpd(hdmi, hdmi->phy.data);
> >  }
> >
> > +static int dw_hdmi_qp_bridge_attach(struct drm_bridge *bridge,
> > +                                 struct drm_encoder *encoder,
> > +                                 enum drm_bridge_attach_flags flags)
> > +{
> > +     struct dw_hdmi_qp *hdmi = bridge->driver_private;
> > +     struct device_node *remote __free(device_node) =
> > +             of_graph_get_remote_node(hdmi->dev->of_node,
> > +                                      DW_HDMI_QP_OUTPUT_PORT, -1);
> > +
> > +     /*
> > +      * The HDMI connector node is optional. When present, chain its bridge
>
> Is it? rockchip,rk3588-dw-hdmi-qp.yaml, ports property. required.

No, you are right.

> Besides, wouldn't you want to act on the DRM_BRIDGE_ATTACH_NO_CONNECTOR flag?
>
> What's the actual thing you're trying to solve here? It seems to involve hpd
> and ddc properties on the connector rather than the dw_hdmi_qp bridge, but I'd
> like to know why they're there.

The goal was to override the internal DDC and swap it out with a gpio
i2c because
the internal ddc didn't work properly, and this patch was the only way I managed
to do this. Without this patch the ddc property on the hdmi connector
was ignored.

Note; by fiddling the pinctrl for ddc scl it was possible to make the
internal ddc on
H96 [1]. So if you don't see the value in this patch please don't
spend any time on it.

But I think I would be nice to override the internal ddc by specifiy
another i2c in the
hdmi connector properties. But this approach might be wrong. I am not
very familiar
with the drm subsystem.

[1]: https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html

best regards,
Joachim Eastwood



> > +      * so that properties such as ddc-i2c-bus, hpd-gpios and supplies are
> > +      * honoured by the DRM bridge connector.
> > +      */
> > +     if (!remote)
> > +             return 0;
> > +
> > +     struct drm_bridge *next_bridge __free(drm_bridge_put) =
> > +             of_drm_find_and_get_bridge(remote);
> > +     if (!next_bridge)
> > +             return -EPROBE_DEFER;
> > +
> > +     return drm_bridge_attach(encoder, next_bridge, bridge, flags);
> > +}
> > +
> >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> > +     .attach = dw_hdmi_qp_bridge_attach,
> >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> >       .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> >
> >
>
>
>
>

_______________________________________________
Linux-rockchip mailing list
Linux-rockchip@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-rockchip
