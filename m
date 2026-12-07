Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605506;
	b=GA9ybBhJIwtfiDE3ILLiqomyFXTzMoFIU6eWMZHXkiIhvqfssEPS/zOQUhKV2dh1ELiV
	 q1UcHijFo9o2SZ1iD/4svyQpVri7mpm5wPkMlEWZ2ypeo3Q+p3p9ZVzg5Y1OJIlRlIEbV
	 UMLZvEBr6QI4U7XVv9S7/+h4bNl8+B4yxDryCNH/Z1DkPv0fFHLZ/edZD6Ybm+BuOvYeZ
	 DDmuNd+AvbhDHVxBK2ImOJqZ8HLw0urXbA9FG0sCNJJy5z3CMme9RsUgfB7nqebezMFpi
	 EQNss3FEdQeGJyw/v/CuccRrJoTLJysQ6JAxiAUr2AP8cVuuq+PNgVIUUh1TTmdLbjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ctcUJmOgpAzNrRbviqxhH2CcC76bQfQvmc+fDjLPQgQ=;
	b=Zlot/RcMN3CRPIQ9dMBIzB2lWiN7gNmPvX4Ydqt1zI8Q7QNpf0h2Pd8nNvKPJ3HzZnIA
	 3hHP/UNCKHEeC1eRWuz/cmKmKVMjVIa1hrEhCAmjGKaWlrKR3zGdEylS2/xtrr8aVc3r8
	 OPK373ixgA+PTg64V/LLBAmBitHKiV8rv+oj13nJNJXts1KHrUoXx+zOU2eYZfubWq131
	 xKG5yZDTixFCJhaT5MZQgBT19cFjeT1QQKJCKNgyQls9ykMrEAv2+UrygsxcWGY3HR3rh
	 lm2/7AId5I+EjByvlpawAvSdKC1/OvPU1+L5AwPttdu5DmpUVFrJMGA4VtvTiG4VxIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqUIZqxt;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7D3606A321
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 01:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7D3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqUIZqxt
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1455393b3a.0
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 17:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605504; x=1797210304; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ctcUJmOgpAzNrRbviqxhH2CcC76bQfQvmc+fDjLPQgQ=;
        b=mqUIZqxtDLCP3maOBwuh3GZyc0NfEIRd5avm+9+C/iZ/2QRSbSP+2OaJf8a/C/8Ya4
         vZGHMVVix+/VPhwkFtiDqKwRFLVc6+GuNzwVbrtHVEbkDFbFzFyKAWTX0ktBMkznXhki
         9hAAxaBjUJ7SXwU1MuWRlwBeUmaXCDgePMuGaQArDsrJgaMuS46AbEmN9pnNMD5OzDvd
         ZR2MTOjiStS7BH+5JB+6SMDButXtY1flYL0NvdQDXsFAYTGaOwJ5tmjK5IXcDFA2TCoo
         WEsaL5RIMgddsJ98l1DMIc9gDfsPvqj+j5SSLgVSGk9fBSJYzWbQxBqV9Sylx/cs+qMa
         wk0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605504; x=1797210304;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ctcUJmOgpAzNrRbviqxhH2CcC76bQfQvmc+fDjLPQgQ=;
        b=DfaGarR/POkvMTtR91uUe+j8g2rYWQ6ISt7U2t5xb99zVF1iHusV4kdgn6pbYDRdH+
         TojRyqfjDceiBG4yhpiNr7l3zhmSRyTj9Z4h2/jUU1BeHpQxty8xyOUYhvtH5jZZ4Pv/
         RfP2D8g1TxCrIlkmj+L+uMsjvvMw86HUzMZfyVubXz1Lpxy/uNIrY2HTE1QlzQ6KrmVE
         B4b4ZFFfkVqdD+okH++jX3johUPWO01Gr7f0Aw1qXzV8FYEHvLCEQkLtGlJLCpSJ3p2B
         +BWSoWZ0ZW98SNCctvOrGYrR1tARWsoNdLYUeS81VJj4PB560xqto9PR4cDezbmQUjqB
         ptCg==
X-Forwarded-Encrypted: i=1; AL+hErHjiFeumGSvvj6JKRSJplOPG6pQvFc8/6bo4NgGtIqCM2KKkQgEmtmRe9/9DAhd7JNtlk3avrxjVyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LWsyaMVmIq1qj/1JBgWBBr1MfaKtrMIXdiFlubvSjfI3y0zB6
	y5Yg3cScMA5Jql8ptlI5x0f2w154fFk7NjwWyxG4ZnA4hzsDeAq/xv3J
X-Gm-Gg: AZFdTZctsrhGsAXXWfc/nqM48PLANkuWpyEr1n2sXmLvbrnDN28j7lcdPAIdcruMhrm
	rJ1IsDPi9RmTYrhMt+KeCHu/pNMIaSrD2QscZegcrbmoK8i3ecoVkunwbtP/na02J9y1ggl6CFG
	uwEkfhZ64Vi2kPLr5Mf+IV7OKy6ZvBc2eMmpdTrJrzm7Sjzt1a0r5kDeQ90LTL8oNdNMYgeJEwd
	6WupaA+Pt9K6j58d4LDh0v4wjuGkNcQaY0QHHvTOcBXpV/WAhWyBXltwSnEeaQx2bzHSVBWRsQa
	R/sTq2E4u1llzljiJxo/msPp0VA+w4UBqBtJRp5gwyesYOvB4XHGIqsSKlF2twtygiqwtuAopTn
	nYg9zjyjIGo3uuE4YteBYgwdKB/CZonnFYssAbdRjEjVE6cn4EVsk/WFx4dnDrbVthHOtP4SlA8
	pQMwTwdEdsot2TnsY8WZSeAUF9Do2LuchfKCkyaSr2amM0BaIPIJu+Wq5o5tGL/vHOyGiENme+1
	D6D08VDwKhEG0D72cX2S/CXkVVX2j4a0ebfUuWePgmgohUgq24uPqYIhxtsgNk/NU7hQ10nrgMI
	ujfEG4BHkwMHZ8ZkpkcKv2Bd7w==
X-Received: by 2002:a05:6a00:2907:b0:8b6:5a07:7761 with SMTP id d2e1a72fcca58-8dccdb96733mr8164158b3a.38.1796605504375;
        Sun, 06 Dec 2026 17:05:04 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1a929f8cdsm678416b3a.14.2026.12.06.17.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:05:04 -0800 (PST)
Date: Mon, 7 Dec 2026 09:04:53 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Minas Harutyunyan <hminas@synopsys.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Felipe Balbi <balbi@ti.com>, Paul Zimmerman <paulz@synopsys.com>, 
	Dinh Nguyen <dinguyen@opensource.altera.com>, "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
Subject: Re: [PATCH v2 1/3] usb: dwc2: gadget: honor pullup requests in
 core_connect
Message-ID: <axYFtYRjhCMj-9gi@inochi.infowork>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-2-inochiama@gmail.com>
 <axMRKl7Cmflc4dmh@vbox>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axMRKl7Cmflc4dmh@vbox>

On Fri, Dec 04, 2026 at 07:17:30PM +0000, Thinh Nguyen wrote:
> On Wed, Nov 11, 2026, Inochi Amaoto wrote:
> > The connector ID work initializes the peripheral controller and calls
> > dwc2_hsotg_core_connect() even when no gadget driver has requested a
> > connection. After a host-to-device role change, this clears SFTDISCON
> > and lets the host enumerate an unconfigured gadget.
> > 
> > Check enabled in the connection helper. So the device will keep
> > disconnect until the controller is ready
> > 
> > Fixes: 510ffaa48eac ("usb: dwc2: Initialize the USB core for peripheral mode")
> 
> Can we Cc stable?
> 
> > Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> > ---
> >  drivers/usb/dwc2/gadget.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> > index 6c8a9f05fff0..5c8e85493289 100644
> > --- a/drivers/usb/dwc2/gadget.c
> > +++ b/drivers/usb/dwc2/gadget.c
> > @@ -3664,7 +3664,8 @@ void dwc2_hsotg_core_disconnect(struct dwc2_hsotg *hsotg)
> >  void dwc2_hsotg_core_connect(struct dwc2_hsotg *hsotg)
> >  {
> >  	/* remove the soft-disconnect and let's go */
> > -	if (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD))
> > +	if (hsotg->enabled &&
> > +	    (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD)))
> >  		dwc2_clear_bit(hsotg, DCTL, DCTL_SFTDISCON);
> >  }
> >  
> > -- 
> > 2.56.0
> > 
> > 
> 
> Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> 
> Thanks,
> Thinh

Hi Thinh,

Thanks for your tag. Since I think this patch 1 is good to go, can I
send this separately with Cc stable? Others I guess it needs a hard
time to fix.

Regards,
Inochi
