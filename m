Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396248;
	b=ONDRUXbMY0UD3N6BQ/q+WPWRvMnxneRVy/CH8nKj7YFirqEakL+cf/5klMrofcnlp4Dc
	 Q+tAjDD86SLGLtwAJgBd/xD9VmCvHjfYdwnm07DNY2G6Cp0A2TB268GUU9nofVUT2hACa
	 DwyuL/ulOzzs64BmiOvT6u3yKxcbi/rTk74PRJJBrP+fq7BBpQ8AjR2hswTTgGfFwgkzJ
	 g9itz11a1OW8d8ahWcphDYHl8McBGevfVKvFHUL6NIC0NkuQ0Jm7QWFfSNC5WoOAfm7BQ
	 e/mVt5/bDumJWmvcy8BwaHjONlnTqU9QdVDjM6QZpSodCnOkwq/mZZiK7KuiHdi9Ccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GG3y3UZ4glegjbFFmhHVJ4+KkPCb8TRFWXbTwnGkRDg=;
	b=oBwc48vJOYh9NWOh7Eq2qzaC7oa5AYTgS7gcde6RCCIgDcM2w3ljvU6K5xBfeCinTVZH
	 GQbiqbBDF36HPBHTPoRVqCO4vDLrp4gMYBgyiHU1yM5ufo0s03WBUG5OVbcXgU2krLXIO
	 cfxvqa9RiHm9hT75AymbnWB5/oBc8jfBuLo8tEC1+SJDPmM+ezqYl6/MG9Dws7xNPwWgQ
	 hIiyKwW+SYUdiFfLY9Gn3FO8cUdYUF7UIrFMUuMqSUWOKiaPTd20QTE3pMn6YtOcTGx6V
	 Kmw3vIl4PLHnH+DV5DoP94N7BP8ZplY9bx5Jn0+J41pVwBNsAFCh0r5TKgiyeZjHOpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Hly0+ZD3;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C69606A33F
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 14:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C69606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Hly0+ZD3
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so9615226d6.0
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 06:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796396246; x=1797001046; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GG3y3UZ4glegjbFFmhHVJ4+KkPCb8TRFWXbTwnGkRDg=;
        b=Hly0+ZD3LLuvV27z4N+KER6vqdPelVqNBD34lIH2M1BweNOE0ZmtcIK9nxPwwrBaxq
         AHpn5iIaiL8DxWAQ+OfTdcCVPG5nO9y89qjYePKX4BDhKmVKMReez44l2ktxro8dtCd4
         5UeXSoNa0ia7v0HHdBEjb0X835YOTKFdowe/8TX/OKwuuu6DrETqG0vh/DXSlZrnJDoa
         Da6rgqKOHq58YkHfwtnNxjMqtywhVhWNHW5OAEiHOcAgJBbEjTVE+nFDWNIaDuLL0HLD
         aXbgiz1ldNLxuUPNsGPD5mcK04e+JePsJrXf4v3RZ9BBXBoNXBlq3qSRfCs3QEc2bVdN
         Qv2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396246; x=1797001046;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG3y3UZ4glegjbFFmhHVJ4+KkPCb8TRFWXbTwnGkRDg=;
        b=KVRT6CnVMaIJ+pMaAKsq8zkXPHIaaGfJfaS+XLjHmkQ1rhfJCsraJnLa+venPv8Iez
         37/tj8ISqJqzqeoVTPf95SxKA6BLDNkdJ926w1QByeS6nXE2ZTbF5czPOw5YYf38k8D3
         kF2RH+VR9roecSLy0HRp1sELng40oLEFP0Sip9FCUj+tDLJNF5rSavrLLXWb2wsPLcu5
         J4AYev1WdG+lEoLKuz++rQS4mW0Wdicwh2PefzG6AeGGVxoFKhwzZd3/wXFXoOzpn6qg
         xI6cCTAW+SywTOvA0QlyR4ztD1LPpHAPTGV2OScLnAw01wpSnfId9b0blVllScDyku+P
         sUMg==
X-Forwarded-Encrypted: i=1; AL+hErHKwmCkWQAg2HgiSZGeF5rVIzVIVVfOu0gvo29GQ2Q4VWlg9C31qwc0bsrVCmWW4/OduE03AFdCFzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDU2vU+q7dnTb+1Z+wzQiF1WGEuoy6USHLDx35vZo+p8gdaeDD
	tCWJpb9b7XIGtZfEy+GdGsLLUQNYlHa9qZY/TYgZCdCHgvUj6A26Ssx1SME+3ZGvsQ==
X-Gm-Gg: AZFdTZfe8u+X7u6XY0dR6ExuK7pQYINqJ+Jd1Ka/B7s9PPORQd+GrkFvOSorKw4kz/s
	5kIsJi7M/CQsKVqpLBpZDvI9DbiJe0A/0Orlke7XkIrMLwxKjYjG1SvFC8IPTcHZ+lwH4t8JCQP
	herb1JKJz08FeykwwDHpT4eEnP0j+646X8bk7Knx0GV+7XL+ZGOfMKLBDSa28R+Z41hk29l37Al
	867Ff8Mrb81d6ghg4ONLSnIdOLAW3LSB0VbC8iuFy/H5jrKUF8JI7E+2SBECxfRqyBrPlEcwUgn
	i+kKfvTNj+g0VpFtS2Yw8Z7uCP/HCQfRjMMPINi8HPEPz7bqx5peOzCFLZeqCsxhQEn/itzvpPi
	crh8OBfKzH22G9LNFybn6VnLORU3F8L9GKrdXEjKWf56qf1vY+xuyw1z8mhqQUWfJPOdZUA7rgN
	G+4FwGBEbK5b+T4LRB1TyLkXkqEAnYVAGhkUin2TCzjbEOixTBTk34xuCIdJlW7iMdXEgqdv2GU
	WQ2JF+pn8Ihe3oHvwtO4Ln84r4lem5mtHeYRmj+E+BAhjOrrX3gqGCCvfW/76gAXRZmOH9Yc2Xh
	USXPsm3LWadaIRJLWIo3Wn5K/ShL
X-Received: by 2002:a05:6214:5989:b0:921:d2af:b99e with SMTP id 6a1803df08f44-921e2471180mr31550316d6.34.1796396245933;
        Fri, 04 Dec 2026 06:57:25 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e3354sm25199306d6.2.2026.12.04.06.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:57:25 -0800 (PST)
Date: Fri, 4 Dec 2026 09:57:22 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: uhci: fix CONFIG_HAS_IOPORT guard in uhci-hcd.h
Message-ID: <a9d840f1-cf3d-472b-8466-f2b1bc84ea4f@rowland.harvard.edu>
References: <179634977291.74470.11965497793381468974@163.com>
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
In-Reply-To: <179634977291.74470.11965497793381468974@163.com>

On Fri, Dec 04, 2026 at 10:02:53AM +0800, Pengpeng Hou wrote:
> In a UHCI build supporting both PCI and non-PCI host controllers, the
> register-access helper tests HAS_IOPORT instead of CONFIG_HAS_IOPORT.
> This prevents selection of the port-I/O path even for a PCI controller
> with an I/O base.
> 
> Use the actual configuration symbol, as the companion code already does.
> Keep MMIO for the non-PCI case.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: dc54ce3e603b ("usb: uhci: handle HAS_IOPORT dependencies")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Alan Stern <stern@rowland.harvard.edu>

We rely so heavily on the compiler to warn about misspelled names, we 
forget that the preprocessor doesn't always do it.  Thanks for fixing 
this.

Alan Stern

> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built uhci-hcd.o for ARM with Clang 18 and W=1 using the same mixed PCI
> and non-PCI configuration before and after the change. The preprocessed
> UHCI code gained the runtime PCI I/O-address check. No controller was
> exercised.
> 
>  drivers/usb/host/uhci-hcd.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/host/uhci-hcd.h b/drivers/usb/host/uhci-hcd.h
> index 4326d1f3ca768d02cf241f5c1275a840f504b711..f66bd22638dac06cacc684f5d2f7bcbf0fa5deb3 100644
> --- a/drivers/usb/host/uhci-hcd.h
> +++ b/drivers/usb/host/uhci-hcd.h
> @@ -548,7 +548,7 @@ static inline void uhci_writeb(const struct uhci_hcd *uhci, u8 val, int reg)
>  
>  #else
>  /* Support non-PCI host controllers */
> -#if defined(CONFIG_USB_PCI) && defined(HAS_IOPORT)
> +#if defined(CONFIG_USB_PCI) && defined(CONFIG_HAS_IOPORT)
>  /* Support PCI and non-PCI host controllers */
>  #define uhci_has_pci_registers(u)	((u)->io_addr != 0)
>  #else
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> 
