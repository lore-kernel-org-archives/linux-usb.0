Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605319;
	b=LQBz16s+b1K7VVxwP/EytKKoLBYAfZugTEwnFQtolSvVHK1+tAE+LKWGzDw8UWQeLh/g
	 IQ/6W0Y8fYTp2tUWNv0183UikUPGWjnYM8DjkQFjVjeTvfCCRV5BXcgsA9q4kqi3kiJB2
	 kymaQhJyeHaKynbCl6a6I1/VpnmGAhmRIJyRc7JLDPN5/cxqTPTfaQh13ee6K34Lptfkh
	 pCwfWzK5dbVSLZBllbWt2KxMVdsxZAA8Hpd96gwnfpR38p9o5hzppqg2tcb8hQ+9ZULwJ
	 fdVWdjicfO6/35SVajele8DA+wHvrfYk+WjF6Pz+vQWtBbQWRkW36Qg1SbDjvvvjkkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=5UxMSAp7mJwX7YI+poCxawp6gNPf58Oj2DLVzhjdQyM=;
	b=h+/RXuTFeniwde7Hzo7qvRaZdGkixq3owl45O+f1KJCDJqWW1qBi5CJOksjZtYnLqi0B
	 LtK45bAm9n2DxFrnjXays1WMRAfDhHhC6aUZvpfPqwrp7QaUlLjzZhfIlxkNT6b8DajBG
	 ZpCYljj5chcVGPf+aeFPldgb9uUKP7xQBS+9aQjuWVQ1OM0Q3/kxFTSY8EJWaGnSJokdP
	 h1Nm7VRP3c/x3s2hveCPJ20m6JEfp0sZ3vge5qQxJ89rzUM4ua8TJk3P6wUmCoURd4B5l
	 fSbStVHTKBXzqaA/hPl0STSkYrk4uIeRXBt4lz87squx8Wxzd54h2Mp1U97UlrX51tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOH8c1py;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929F7606A321
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 01:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 929F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOH8c1py
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f11330e550so16514485ad.0
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 17:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605318; x=1797210118; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5UxMSAp7mJwX7YI+poCxawp6gNPf58Oj2DLVzhjdQyM=;
        b=EOH8c1pyoVKr2oQS/MnmEgLQG8dRqsB6YNskzs6QWtC937RtPOf3KVaTK2IDfpk0YW
         SRtsGbsDXqcsskNvQcLzFlFZLZRSHviFdEX41erXWECTgMkjbyPaMe92ft20Xc6tVqp2
         xW7gFXkv9dswBALHEcfHKibnuf8fwvUK4BURdvX29xnaYCyNCarG3HsNlJHdMIbdQ90S
         zoUhdJAMcrT9mfO9ecw0LOrfIrOEhimnDWCPhzkJ9YU1OiMX0GxrYmdhMKh6AHULoiy2
         72IhBKaQY32n3k93fegVr5BswcKaxPqANqHwOXn/nUb6KsxfAdjNwyZp1EvnfZDV6XaB
         rpHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605318; x=1797210118;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5UxMSAp7mJwX7YI+poCxawp6gNPf58Oj2DLVzhjdQyM=;
        b=EFc64oIxAX5YuMyQIQQPGQ+hoBnOLovYMZoMSBWeymU6OJT3rn361yJdEkmSoUDEQI
         ua0nEmdE/EtoDe59CkfQuqcw7JR7cIr8pS+56BQkq9WV92kOQWwNpUipUFwcK3t4v7e+
         1vKr35A9QppXbBhZkEKQidTkqcP2mL0EN1YErfSafEtXkmug6YQ8hZr13mw5d0H3/xW2
         arGkpItjpWrq6jZzdMrrD6LHwIMd1NlThhB4F3epDb634NOQyXp2GCYOqtAvlDWat9DK
         AGczFHZzYzoki++XJWmy8kryS1Ec667gCaldj6ibnEglCHWE0Aqmio6stb4TUIvyTBUG
         TEMw==
X-Gm-Message-State: AB4q+uGlMffLHH7HpRB1funAPEmjiOagLcV6eDTeLWfpKfDtL29CF7Yj
	NYZ5pvNdbrnySG0kQdML+ID+kB+RZ7XCekb9NQtRSqg7Tozg1m2ZWsUw
X-Gm-Gg: AZFdTZdF3KcyW4qeIxzE0GwnemaVOM6vc+FmHgVUqr9PRASV/RaLnemXXthxlKtpHze
	GaTM+YFckBUuw9J22HFfVE59Z1+uDGyoE+GXYStKISFYsUDkSGyCAGmSFvqlunlc5dBSQa0tihi
	8t9pVn2jxHs+ReHu/ERyQE/JYpnopepGzZGrs+UzYNZRw+psko8r0rGyBshOvFCMxn9ZnvKfEMy
	Qeu7PuVDXwPyy2qzZXJIhQAf5pNshsYFdN6kO+HQSEcqEjWVK2mPaRysKJmWJ/rG7O2mR454XSy
	zRIJDQE0sWHhBGJcgvQZ2/LP8+IEUi9xjPJZCJBtIMKqt0leQBDHMuA4Xx2CROwHJb8LFWZ0skb
	wnWL/X8oLvKW6WZFpq8yLiqyvtG1yf0JmZsL1c0U8FaB4j2BISqapYRNDeBOGYnop++94nua8q8
	hTqBSF2EQ/oG2tvHCQhceruqJ+i8eTu7jt0TWcelD0zHhWtKNr6/L4IC4LBQso2ySdqlJJ8I9Qr
	SOmpWLirj4gyInZcvQDzGVDp6Wg9u9OmRCnqXTDGRDSCYWOFZrdc4I8Y/x6aaGehRlvFK2lBhiB
	WY0w++PJ7TCHILNL4oUvGTFMAQ==
X-Received: by 2002:a17:903:11c3:b0:2e9:64b9:a333 with SMTP id d9443c01a7336-2f1ba12d6f0mr93234865ad.19.1796605317660;
        Sun, 06 Dec 2026 17:01:57 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ec40sm40483865ad.72.2026.12.06.17.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:01:57 -0800 (PST)
Date: Mon, 7 Dec 2026 09:01:47 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: sashiko-reviews@lists.linux.dev, Inochi Amaoto <inochiama@gmail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH v2 3/3] usb: dwc2: Add USB DRD support on CV1800 series
 SoC
Message-ID: <axYFMrwrmCa-61PB@inochi.infowork>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-4-inochiama@gmail.com>
 <sashiko-outbox-208425@kernel.org>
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
In-Reply-To: <sashiko-outbox-208425@kernel.org>

On Wed, Nov 11, 2026 at 06:18:28AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] usb: dwc2: BVALOVAL cleared in host mode in
>   dwc2_ovr_init()/dwc2_ovr_avalid()
> --
> 
> commit 5b3a06c8f6671fc6eef64472919667bd9e08400a
> Author: Inochi Amaoto <inochiama@gmail.com>
> 
> usb: dwc2: Add USB DRD support on CV1800 series SoC
> 
> This commit adds a force_bvalid_in_host quirk parameter and enables it on
> CV1800 series SoCs so that GOTGCTL_BVALOVAL remains set in host mode to
> avoid a persistent Session End Detected interrupt storm.
> 
> > diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
> > index 3dc194657e821..3df63c0b88d80 100644
> > --- a/drivers/usb/dwc2/drd.c
> > +++ b/drivers/usb/dwc2/drd.c
> > @@ -28,10 +28,13 @@ static void dwc2_ovr_init(struct dwc2_hsotg *hsotg)
> >  	gotgctl = dwc2_readl(hsotg, GOTGCTL);
> >  	dwc2_ovr_gotgctl(gotgctl);
> >  	gotgctl &= ~(GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL);
> > -	if (hsotg->role_sw_default_mode == USB_DR_MODE_HOST)
> > +	if (hsotg->role_sw_default_mode == USB_DR_MODE_HOST) {
> >  		gotgctl |= GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL;
> > -	else if (hsotg->role_sw_default_mode == USB_DR_MODE_PERIPHERAL)
> > +		if (hsotg->params.force_bvalid_in_host)
> > +			gotgctl |= GOTGCTL_BVALOVAL;
> > +	} else if (hsotg->role_sw_default_mode == USB_DR_MODE_PERIPHERAL) {
> >  		gotgctl |= GOTGCTL_BVALOVAL | GOTGCTL_VBVALOVAL;
> > +	}
> >  	dwc2_writel(hsotg, gotgctl, GOTGCTL);
> >  
> >  	spin_unlock_irqrestore(&hsotg->lock, flags);
> > @@ -45,18 +48,26 @@ static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid)
> >  	u32 gotgctl = dwc2_readl(hsotg, GOTGCTL);
> >  
> >  	/* Check if A-Session is already in the right state */
> > -	if ((valid && (gotgctl & GOTGCTL_ASESVLD)) ||
> > +	if ((valid && (gotgctl & GOTGCTL_ASESVLD) &&
> > +	     (!hsotg->params.force_bvalid_in_host ||
> > +	      (dwc2_is_host_mode(hsotg) && (gotgctl & GOTGCTL_BVALOVAL) &&
> > +	       (gotgctl & GOTGCTL_AVALOVAL)))) ||
> >  	    (!valid && !(gotgctl & GOTGCTL_ASESVLD)))
> >  		return -EALREADY;
> >  
> >  	/* Always enable overrides to handle the resume case */
> >  	dwc2_ovr_gotgctl(gotgctl);
> >  
> > -	gotgctl &= ~GOTGCTL_BVALOVAL;
> > -	if (valid)
> > +	if (valid) {
> >  		gotgctl |= GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL;
> > -	else
> > -		gotgctl &= ~(GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL);
> > +		if (hsotg->params.force_bvalid_in_host)
> > +			gotgctl |= GOTGCTL_BVALOVAL;
> > +		else
> > +			gotgctl &= ~GOTGCTL_BVALOVAL;
> > +	} else {
> > +		gotgctl &= ~(GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL |
> > +			     GOTGCTL_VBVALOVAL);
> > +	}
> >  	dwc2_writel(hsotg, gotgctl, GOTGCTL);
> >  
> >  	return 0;
> 
> [Severity: High]
> Can dwc2_ovr_avalid(hsotg, false) and dwc2_ovr_init() still clear
> GOTGCTL_BVALOVAL while the controller is in host mode, triggering the
> GOTGINT_SES_END_DET interrupt storm this patch aims to prevent?
> 
> When switching from USB_ROLE_HOST to USB_ROLE_NONE, dwc2_drd_role_sw_set()
> calls dwc2_ovr_avalid(hsotg, false) and drops hsotg->lock before
> dwc2_force_mode() switches the controller out of host mode:
> 
> drivers/usb/dwc2/drd.c:dwc2_drd_role_sw_set() {
> 	...
> 		} else {
> 			dwc2_ovr_avalid(hsotg, false);
> 		}
> 	}
> 
> 	spin_unlock_irqrestore(&hsotg->lock, flags);
> 
> 	if (!already && hsotg->dr_mode == USB_DR_MODE_OTG)
> 		/* This will raise a Connector ID Status Change Interrupt */
> 		dwc2_force_mode(hsotg, role == USB_ROLE_HOST);
> }
> 
> Because dwc2_ovr_avalid(hsotg, false) clears GOTGCTL_BVALOVAL while the
> controller is still in host mode, interrupts are re-enabled at
> spin_unlock_irqrestore() before dwc2_force_mode() switches to device mode
> (and if dr_mode is USB_DR_MODE_HOST, dwc2_force_mode() is not called at
> all).
> 
> Similarly, dwc2_ovr_init() forces host mode at the end of the function
> whenever hsotg->dr_mode == USB_DR_MODE_HOST or hsotg->role_sw_default_mode
> == USB_DR_MODE_HOST, but only sets GOTGCTL_BVALOVAL when
> role_sw_default_mode == USB_DR_MODE_HOST. If dr_mode is USB_DR_MODE_HOST
> and role_sw_default_mode is not, dwc2_ovr_init() enters host mode with
> GOTGCTL_BVALOVAL cleared.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261111055628.183891-1-inochiama@gmail.com?part=3

Yes, that's true. It should also be handled for exiting the host mode.

Regards,
Inochi
