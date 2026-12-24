Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127030;
	b=bipT5vZuixzW28alnCVY7NDBNOw9/s8TgjMkYhcIlRquYwiMiJZs9sb1UdwNsaOIQCkg
	 JeR5hF8tfnDihDa3Qez9Fgot2VWICWFHRCiMxfbtxw2qD0avbslFmi3VH4TVYZ8o+9Mje
	 ZdlpJr+hOZ1I89v8C+rlt9Fl37R31CUicNl0RyewTrLpokNZjJCFXZXtiVmcpTahV+nwI
	 Ke5AFa9mB1+g/aBR/OHPp2gEj2TP4GQQ/AXs+1hVII1eg2pFPls68aDKFgbG7cSJBjJCx
	 cMWN1y0GD4GpdChy8ysQWSGOL/VCnrNT9iXddWsIcTLX0k6drmPbXs5d7v0IF3zcgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=089pBpNkyjm8i+lTuwjnxis3e8IsZ02QcWyEqClzbuA=;
	b=Aum7eJp4P3edmcNfWaBCaYlMBFuEltI6UCxhu64FdwotgjXnCvKs8WlApIRnwrxl59zH
	 cNTvGl49LiXkAx/YJnIHvDJW+3yO+/09i4kuwrU5gbJxP/AuSSmdogI5NYvz3aYEVOKVr
	 AvD+QJlOuRS97zmTvD08scjQ6f1arRVnvJ0cyEoFP2JVAOy6N9V+Zc4A/L8tCr5qjRrHP
	 f+TeFOZVGU5Wgjq5aqXGotGBDvTXcLp6cL/cAghNEZXXOVrZHmYPWFEqgutBlQQSfJTHg
	 l4d9/0oxvBxgR94lYln/234D3ok6rXDCs9Bi8+8XCx+M/kGlNNYc4tWLK1cAHUVtayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=u99VQZoV;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF113606A31F
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 15:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF113606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=u99VQZoV
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56077e737d8so31140631cf.3
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 07:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798127029; x=1798731829; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=089pBpNkyjm8i+lTuwjnxis3e8IsZ02QcWyEqClzbuA=;
        b=u99VQZoVGxNlyV60MZQ8Tzvw9bJVSO7I01E64ZU4gzEDyRXfNgQg6LKz7yF/23gwfw
         fkmPJfyg5+UuejRaMrcejqRbQIRhp4WPoxpha6K0U8dDUZihb+RdS9J53Z/I2+m8g98U
         SXr7b/LXTaaeVo+cocvbt40zYBEFvkIlt2v6Xyx8HJzuFaHTETcRNcaCfNB0lKlsnFHR
         rF46zKrWwPNXYO++6U0gG1MBlmDJk677+iEQxkTQhhcstma+L9klsXDK/k2qf/iYV6J5
         mYncozItu+UY2m14qTRWP+QPsfvcH5qZ9ZHPrSqJoYjePSzYGl1KmUoU34xOsXM0PxpV
         OoMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127029; x=1798731829;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=089pBpNkyjm8i+lTuwjnxis3e8IsZ02QcWyEqClzbuA=;
        b=KvvxBUj1QUmzja3ma1DtOTs1dkjpkAFD11hrPAMspy76SdmZ3gVj7im3vehjWi5Ehy
         CRUJfJFinfB1yThaYUImSswrMohD1b1/rt4afPdAx0t7awAoM/a+eTHH0jxPkjDakgCW
         efSlDynU7BuDeTy19Ts9r6qOb5BGgGOdLNTGRlxGUoYcm6N6GUlROrTLSOYPOKNXsMXi
         UHneniAq27bj6nGhw2oA7nle7449F7CJCUGw+ZZV+Q7pcUWjichtTDjlJ2j1REXWCE8a
         uCI8zQ2rv3jfm94dVMTwTeN2+yAim92ADmHNTLN+Zfqg1R44ZLYBOJCJc2eAqWA1rhQs
         AjVg==
X-Forwarded-Encrypted: i=1; AL+hErGhFNOHSVt5WBXJ1+J6LGnB1t8c/ZoylV2qlfA1R1tt9kJMclEhNuMgSgGx2rDVDQb3oqc5C1wa2N0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF4QDE9bVaLLSJrfWyrEQ0zrKoNpT57HERbHkkJPim7W9ll36E
	1zo66stMaHB32w8OiMgUrpZMK+jS9SqqTZVa2kFYcheZY73fGq/1WwSFoydM0uqQEw==
X-Gm-Gg: AZFdTZf00iYea/gVvO16oyLOGoB/tc8QIwrzWIEBaxKTB2arKthI7agFOsxiUBfj7BQ
	lzeF13He/+xukrQlg7k5/sLLKEQhm514aGdFBq7m6aoozzM+ZBim/gBUaUoiYjR83vJvODYUf9z
	Lriy2yarIzp7S1ynOcqz+uaZXXYRpxN0LR6sySv0v8QSJNd5+QcCMrg1YAWcgBTlp+agZWAJkh9
	fLusUYqSh73b38WoMqbhyTG4xyQ71JZkcnl+7AD9FM56XimyJxZGGM1b2wGnbkQKxa5TygbOBb9
	YQenbV+NlwWbB+alN83Kpq0dHYhpiR73EW6KrFcov28U03roRK5oo/K8sF/LBoMB7ur4Yb5IaAZ
	/IY+Y+SOPUlqbtPX+NyitsVD6kV+ogGTVHDeHkHlavHya5JCfVzdZGAotdDMay21Q5CSS1Uj8am
	ZkxhV+2fFVBwDfLU1OjYbIknA+jJ8057ItWvSGg8DR9gojZV9uJq634FyukDaAIj54OcboUrWxO
	nRmQ1erh1aXP2U5YYObHJtTJZGh+CWzGAw5uLfgTNIZ8OiN/l0Z8ZG3ibF1TTC7Nq3iW7tcwXED
	rNRNIX94A9voOSNENl2Ejo/rbW6juEbxrcQL38AUycODDkm8lsI=
X-Received: by 2002:a05:622a:448:b0:560:8046:a9ee with SMTP id d75a77b69052e-5608f45b640mr162418941cf.32.1798127028632;
        Thu, 24 Dec 2026 07:43:48 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a42bb6csm143909341cf.0.2026.12.24.07.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:43:48 -0800 (PST)
Date: Thu, 24 Dec 2026 10:43:45 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 6/6] usb: gadget: gadgetfs: avoid writing through the
 const setup pointer
Message-ID: <a542aae9-1cd1-4333-a9ad-76f1dc4bcedf@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:20PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> gadgetfs_setup() receives the setup packet as const, but clamps an
> oversized control-IN request by casting away the constness and writing
> the truncated length back into the caller's wLength field.
> 
> The setup() callback has no business modifying the setup packet, and
> ctrl->wLength is only used afterwards when initializing event->u.setup.
> Store the clamped w_length into event->u.setup.wLength directly instead.
> 
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

This patch needs no comment.

Now that I've gone through the entire series, one thing sticks out: 
Patch 2/6 (always allocate a separate buffer for control-IN data) is (or 
maybe I should say, could be) rendered unnecessary by the later patch 
5/6.  Consider dropping it.

Please feel free to respond with your own thoughts about my comments if 
you disagree with any of them.  And go ahead with resubmitting the next 
version of the patches when you're ready.

Alan Stern

>  drivers/usb/gadget/legacy/inode.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index e0657b395..54de44388 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -1664,10 +1664,6 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
>  
>  	if (w_length > RBUF_SIZE) {
>  		if (ctrl->bRequestType & USB_DIR_IN) {
> -			/* Cast away the const, we are going to overwrite on purpose. */
> -			__le16 *temp = (__le16 *)&ctrl->wLength;
> -
> -			*temp = cpu_to_le16(RBUF_SIZE);
>  			w_length = RBUF_SIZE;
>  		} else {
>  			return value;
> @@ -1823,6 +1819,8 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
>  			/* state changes when reader collects event */
>  			event = next_event (dev, GADGETFS_SETUP);
>  			event->u.setup = *ctrl;
> +			/* Report the length we can actually handle */
> +			event->u.setup.wLength = cpu_to_le16(w_length);
>  			ep0_readable (dev);
>  			/*
>  			 * Return USB_GADGET_DELAYED_STATUS as a workaround to
> 
> -- 
> Git-155)
> 
> 
