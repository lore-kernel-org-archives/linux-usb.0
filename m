Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605181;
	b=FNx0bvj82HxIYoZ8zmF+OTaNPTia9SQZKpnv+Wr+3AdbGFEoF9FEYfeGKWbkpwWQqMol
	 +oJNeeCgVT746S4zwPjeaWOnY0TxoxOOwv3J1406Gr5ZPzTXT33zmofvMDLI+jwRl+bKh
	 e9a6DYUp9PxERMCNU9KTSSQvOendVcNl+R44rsPvWqUgfOr5rRnuBX6pGrQhNEdY0MEdN
	 IhXkqeb5PbxZHwn1SFumUd81QFKOd+fEtCKWgu3Tx2naimUYdq9Cwsc+Tdo+EWzKYjnSV
	 B34dFznxK05PeoxpLBzE1TSloHlCqayaHIvnaQdJYebaZrb0hNmyTWHMpEq0t+DxIiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=95Ga2+AP3Ok3jKDL/foZzHLfXn2rw01AfhJO9R2RoXc=;
	b=mlVcc5ihorX6dw+pQfQ9zUtWkEUPNWbKtzNk6SYLDZnXC0VgFC79jNiKvPcL5peCRlMD
	 BIAM2MiRmOyLJpcrQpK5QK4mWKS5smMoI2yhQ4aYJ+Tx2CorKxkxjwpipkYath7GO5DIK
	 xXriySkQ5VO19meTmbp/u6ce8WI5qEAeY6ECHvdvukESHPsP9kbMeG89ylmYF0cnuiaI4
	 sm/1GcwWQ/1F53eSx7ns6cahe+VytXyXje7jlWM5GljE59Hk5+tISfWiAIbacY+PvWYDT
	 0zHbfUp2J5jvEYU8fgB1cXlDlxPHuCbgt5HbqMzaaRTPwoMZjDNoIJjm86n4+4HfPaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXR0abHC;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C577A606A31F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 00:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C577A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXR0abHC
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cded697ba49so1078311a12.1
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 16:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605180; x=1797209980; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=95Ga2+AP3Ok3jKDL/foZzHLfXn2rw01AfhJO9R2RoXc=;
        b=dXR0abHCmvOd0Ftv3B7c5yLvBxnHEe2oZoUnZMEs6y8tXV1NygZYjFW059KfIxBji8
         WSADpCOCQl3B73jmi80Tlk/7sUlv/y+4x+wO+unA+2GoDDfvdDzhDUk9mgWzjvpQBpGf
         r2y5meK+k8rvTq5tkTzXhMitihYo2RKwMCyVxhoebElv0LICqt2A36V8M/XYeqDDPRZa
         ZC8JlgaydmyygKHAkoEXgFvGAI/lW1PB4YyTa246zrhhEPzoHRut2MYKY9NvPWs8IqZ5
         oE6L3459f4iPN1loHZFNZhNPpoIUiMdNZ3nb5LkJ/tRzboJQ5McuUnJ3Gyva3P9VTaGJ
         368g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605180; x=1797209980;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=95Ga2+AP3Ok3jKDL/foZzHLfXn2rw01AfhJO9R2RoXc=;
        b=OnStHvKLcIxCUvD9OfxlrTLGCa7roSbtEEsdSYbNIYElP/j/QY59tzwzj16qKGvrnC
         Eo0NwjOEuOoPAseLL4ZMKJideAV2slptinXr/SRokbNhtY1H8cH8PluYcVqowp0HXiNp
         MFpDUegQpoAweTXDgYNNHa9A3d+3kxd8Nj7Nv3jTZy049/bqZX7vzTPuYbCRxGTtD5tj
         gx4IfCYY3lziPAY0ycHGnVNkFWpnLkBGya5N8eP7++8hcrTHeMjsGv3f3aeMsp9gG5xG
         zbuvbYwyfPMhNeKv4KKBVV6KXjDRlHPN6/rDMnTDjXPDpr0IWeM4fD3aajiWt1W6dPhY
         gIIw==
X-Gm-Message-State: AB4q+uGsK7GoOAVipDozm3ZTl5gblwZYjbMF6En+zu2UeZYlqjFbzxmy
	uYI8GBu/M8bQQoazl521I7Fe2486yXxA3tFh5a9itmfI1BvLsJFHem8K
X-Gm-Gg: AZFdTZeewdQS9hztK7UcCKlyTixPq0FGYRyonpQKc5mufLldRMPOWYvY3vP4QMmMsLU
	23kObvwhWkTIkYUhS4nuWI/vyHlxT9gLecn9jL4qJ9uWvijpJDpn13hLoXmf4T6pKGh8jtptR0C
	NU3oFPPpkVl+uDWM36Sw8KTUY0Z6EII0864u36xXfOY36yt29K7UrF4ZDgxhQ3tANYVVAeJwZER
	6F+/FajV3JhUT5clMkNW4iHPRCqNtFR3jLdlYEq1teNl87PVg5qVAW/a3jPPfKRPIN4bGiH5zO3
	lM7nJZzov8UQjt0eqJb681PSGsNMk6zpy8XnOVmmKPd0bDdSUmD10CcWoBh6BNoTRijY5FOtV7M
	FQPfMqehIms9mZ1shxelglPRvuaFmnjRZM22hygs9qsmQN6RWoQSZCcO8x2XKSurCAADSFHX/dl
	FM+O+c/Hk4ljEC8ITTwXa1xnIX4AnTTYM3bU0i7jnwD7tAf8BhsGEk6qtLuB/qodxbPPlkuWiFW
	sm9cepJCu61HY1yV6a3MTKs83q50kcSd2bTEJVAxOjNJA4TcnXYI5rzuG9t2FsYvvdU/b5Hxet3
	tqDwu7PNpgOqVy5yqdyjVHV5eg==
X-Received: by 2002:a17:90b:2d03:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b5e06bdfbfmr8019792a91.43.1796605179985;
        Sun, 06 Dec 2026 16:59:39 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm12733614a91.7.2026.12.06.16.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:59:39 -0800 (PST)
Date: Mon, 7 Dec 2026 08:59:30 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: sashiko-reviews@lists.linux.dev, Inochi Amaoto <inochiama@gmail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH v2 2/3] usb: dwc2: drd: Sync the generic PHY mode with
 role requests
Message-ID: <axYD7DybUyZwWu-q@inochi.infowork>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-3-inochiama@gmail.com>
 <sashiko-outbox-208429@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-208429@kernel.org>

On Wed, Nov 11, 2026 at 06:20:15AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] usb: dwc2: drd: wrong PHY mode for USB_DR_MODE_HOST on
>   USB_ROLE_NONE
> - [Medium] usb: dwc2: drd: phy_set_mode() called while PHY is exited in
>   dwc2_drd_role_sw_set()
> --
> 
> commit 2436b9203ac01c46908592e593c8d76d66df4918
> Author: Inochi Amaoto <inochiama@gmail.com>
> 
> usb: dwc2: drd: Sync the generic PHY mode with role requests
> 
> This commit updates dwc2_drd_init(), dwc2_drd_role_sw_set(), and
> dwc2_drd_resume() to synchronize the generic PHY mode with the requested
> or default USB role.
> 
> > diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
> > index 1ad8fa3f862a1..3dc194657e821 100644
> > --- a/drivers/usb/dwc2/drd.c
> > +++ b/drivers/usb/dwc2/drd.c
> [ ... ]
> > @@ -111,14 +113,11 @@ static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
> >  	 * mode and sessions. It is the case if cable is plugged at boot.
> >  	 */
> >  	if (!hsotg->ll_hw_enabled && hsotg->clk) {
> > -		int ret = clk_prepare_enable(hsotg->clk);
> > -
> > +		ret = clk_prepare_enable(hsotg->clk);
> >  		if (ret)
> >  			return ret;
> >  	}
> >  
> > -	spin_lock_irqsave(&hsotg->lock, flags);
> > -
> >  	if (role == USB_ROLE_NONE) {
> >  		/* default operation mode when usb role is USB_ROLE_NONE */
> >  		if (hsotg->role_sw_default_mode == USB_DR_MODE_HOST)
> > @@ -127,6 +126,13 @@ static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
> >  			role = USB_ROLE_DEVICE;
> >  	}
> >  
> > +	ret = phy_set_mode(hsotg->phy, role == USB_ROLE_HOST ?
> > +				PHY_MODE_USB_HOST : PHY_MODE_USB_DEVICE);
> > +	if (ret)
> > +		goto out_clk;
> 
> [Severity: Medium]
> Can this call phy_set_mode() while hsotg->phy is powered off and exited?
> 
> In USB_DR_MODE_PERIPHERAL, dwc2_driver_probe() and dwc2_hsotg_udc_stop()
> call dwc2_lowlevel_hw_disable(), which runs phy_power_off() and phy_exit()
> and clears hsotg->ll_hw_enabled.  When dwc2_drd_role_sw_set() runs before
> udc_start (for example when a cable is plugged in at boot), only
> hsotg->clk is enabled while hsotg->phy remains uninitialized.
> 
> phy_set_mode_ext() invokes phy->ops->set_mode() without checking
> phy->init_count, so PHY drivers that gate clocks or assert resets in
> phy_exit() (such as phy-meson-gxl-usb2 or phy-ingenic-usb) will perform
> unclocked register accesses.  When dwc2_hsotg_udc_start() later calls
> dwc2_lowlevel_hw_enable(), phy_init() also resets the PHY without
> re-applying the mode.
>

That's true. The phy_set_mode() could be called when the phy is powered
off in some corner cases. It seems like I have to improve the PHY and PM
lifetime management of the DWC2. According to other drivers like dwc3
and cdns3. The driver should hold this reference by itself.
 
> [ ... ]
> 
> > @@ -160,26 +166,40 @@ static int dwc2_drd_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
> [ ... ]
> >  int dwc2_drd_init(struct dwc2_hsotg *hsotg)
> >  {
> >  	struct usb_role_switch_desc role_sw_desc = {0};
> >  	struct usb_role_switch *role_sw;
> > +	bool is_host;
> >  	int ret;
> >  
> >  	if (!device_property_read_bool(hsotg->dev, "usb-role-switch"))
> >  		return 0;
> >  
> >  	hsotg->role_sw_default_mode = usb_get_role_switch_default_mode(hsotg->dev);
> > +
> > +	if (hsotg->role_sw_default_mode != USB_DR_MODE_UNKNOWN)
> > +		is_host = hsotg->role_sw_default_mode == USB_DR_MODE_HOST;
> > +	else
> > +		is_host = hsotg->dr_mode == USB_DR_MODE_HOST;
> > +
> > +	ret = phy_set_mode(hsotg->phy,
> > +			   is_host ? PHY_MODE_USB_HOST : PHY_MODE_USB_DEVICE);
> > +	if (ret)
> > +		return dev_err_probe(hsotg->dev, ret,
> > +				     "failed to set default PHY mode\n");
> [ ... ]
> > @@ -230,6 +251,11 @@ void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
> >  				role = USB_ROLE_DEVICE;
> >  		}
> >  
> > +		ret = phy_set_mode(hsotg->phy, role == USB_ROLE_HOST ?
> > +				   PHY_MODE_USB_HOST : PHY_MODE_USB_DEVICE);
> > +		if (ret)
> > +			return ret;
> 
> [Severity: Medium]
> Does this switch hsotg->phy to PHY_MODE_USB_DEVICE on USB_ROLE_NONE when
> hsotg->dr_mode is USB_DR_MODE_HOST and role_sw_default_mode is
> USB_DR_MODE_UNKNOWN?
> 
> When role is USB_ROLE_NONE and role-switch-default-mode is not set, role
> stays USB_ROLE_NONE so that A-session valid overrides are not asserted.
> Both dwc2_drd_role_sw_set() and dwc2_drd_resume() then pass
> PHY_MODE_USB_DEVICE to phy_set_mode() even when hsotg->dr_mode is
> USB_DR_MODE_HOST, leaving the PHY in device mode while the controller stays
> in host mode.
> 
> In addition, if hsotg->dr_mode is USB_DR_MODE_HOST while
> role_sw_default_mode is USB_DR_MODE_PERIPHERAL, dwc2_drd_init() sets
> is_host to false and configures PHY_MODE_USB_DEVICE, whereas
> dwc2_ovr_init() forces the controller into host mode:
> 
> drivers/usb/dwc2/drd.c:dwc2_ovr_init() {
> 	...
> 	dwc2_force_mode(hsotg, (hsotg->dr_mode == USB_DR_MODE_HOST) ||
> 				(hsotg->role_sw_default_mode == USB_DR_MODE_HOST));
> }
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261111055628.183891-1-inochiama@gmail.com?part=2

This is the same problem as the previos one.

Regards,
Inochi
