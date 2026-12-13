Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186413;
	b=Odwh0uRCKMSGesnB9hMxCL+zBF3W+uj/tlcoFRCUpnzMIQmVDWCQFqAz+hvxs7LFgNTB
	 EUWFsF/0TmwnFYz96jZy6Ir9luK6vrFibqmmbjSFlqdTG36Bb0+WmFEDc/PhUNv+r8wNS
	 LKmbogpyJfl3uNKYWxVGc7rRaItRfA5iBB79XRh3LcW0kMMzPMXu6uRqvBOxA7BHHNcBV
	 kCzpxKXiBxpcO64qUFbrqP2vjFGqM78LCHvzPsaTdQkJL40Bw4G5OSZQuYrTUO9uIymrZ
	 JQPDx0qcSFuoEuWpUar9wZj75szviW+mjI+8upbbcEujoO5BoD9MITY/ZJpg31tvAsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186413;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fXqiDBVe/LhGSOdeUBXP0bSuM7c/gOX+WfmbFIDBo6Y=;
	b=2hhukmBZPqXDD9Ym59qqSUXNemiNGRxSKkYlYQ+IAMBpGKSMmD+n9YuSd2GcvGc9vLyH
	 Rh7WHdrg06PiIgPLvZ+r8+wNVvO/qVbq8lZTAuh32PZzSJz7XoSVDW2Udh4bUvmqtt7rE
	 MiQiNCIM/gKZINmWQy3mBZGKwtjdR24/4KOdHPJSSDBEwVDtsDR+zDla93SK/spCpi4qG
	 DTwqS6kF7MwaZdXP4AdNZAkkzLsPvb8TAz88CbHNnpu8IQLLSJ4rz92dE76SUImKj4DZg
	 0a8WJ4fF40abmuzFZPDbWfKbViqBUdkmIha8qKJB9SGtBBUx9IOpIJeFLtpA+1JH4LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63963606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 18:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63963606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso1064089b3a.3
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 10:26:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797186412; x=1797791212;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXqiDBVe/LhGSOdeUBXP0bSuM7c/gOX+WfmbFIDBo6Y=;
        b=kGAnbh5xrxkz3RdXZ2rJSwtU5Cg1YdiVp60AXFFWub9xGfPYCDw8uoP+1qRFTB8q++
         h6xYUQV3lkNYhC3qA4THEEuTzD04gVVBZwNxHrFXZTWyL+JI7PsWYPtx0SdnF2xxEZkg
         x9CVVEyQi52+XzV/7KKijFlbZ7JXpH59vQRJQmd7AVxoBVbsg4afOxWZtkHek5wopV0x
         jhqtA7ANfvOqI5z0EG8uI2WufJxXpahyJd4pcGpSxqQcxMg1YGteJpJF32MsyvXIb4Dl
         0tUE858xKtzcdmvM4na9RKmWD7PyOzly4ufOicxR3psqWvsx/875/WPSFXjgL8shj6Do
         DWBg==
X-Forwarded-Encrypted: i=1; AL+hErHt1fzgPja3mULf13IRhV7L7AYNrQPJAuOJAFYpZaLSSUxV+P6El4cOH7AK+6vUYXuzX4uG84d9ZSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZWJvTKIzdlNtMQ/RvtE3BInpqUIks/IrXT4o2FxWkWlADcwQy
	xe6EpCqC0lSyhm5XvJnli+8dnlJiA/2Oy66pCxtOPOcMi2NasCQ6NYwY
X-Gm-Gg: AZFdTZdKwlOck4z7Fa4pq51/twHGfmwz9120WaAyEwzR9YvmUgmpC8xfGI6k0/jol9s
	wIe61pEy/Kxm+DdrxLb5efB/VsztsL8xYcRgPf7RYqOpJItcldLL/Qwhc7/5AIsxPSTu8UzMsed
	d8VXyU3cZiT68PdhazmN8ZPbrISp3ZRSZy1CmDoaN3gi8rTYVJSz4eakW0st2fe46QHqktJUJp/
	s9WzgDxFnY8/wFBme2irZ+f67gb++RCgn9CLV6n/ajQ8DhFW7+B9cW20UG47ZeYD5gre7j7sr3u
	MKk8MhqF38CX4KpEf9ncCdqZzs4Ke3y/p6+e77NBdf+Q8IbdR5wJQJY8RG7d6J3Pf4VPccE3lFX
	wEKw8P2fvKa8/aCxSVyy+RTJi6tkZlCgnjytHcAzMSiIem81stpjl0pujdrwkmccet4HIOcMHZI
	1y3dny5VrGiT84c5XbLa1c41pRlKHGb7qBhasdWTuwa8ipajVLT3sihXM7SspN/N3ys5tKWzOoJ
	1lvbcXg4nAmI5jhAEsfTO1vpThg4D4cnu/essYzpFsVeHxRWheV6y/f6672ljr2P7rjcrlZ5zg1
	Z1W+9WfM43baQ7l8giZeD4wd37OX6PjM8tS/LR4M8HC2JaU27N/1ErJe/mOLMK+YynFtPSeKJyn
	zvONhySvBtCcf2o097WE47oELxY8R0N5uXbWSNuOGwnUZwQjJSwRT77kPITklEgHsKntjh7MQEM
	dAj+wDppBS
X-Received: by 2002:a05:6a00:928c:b0:898:e7e7:c0df with SMTP id d2e1a72fcca58-8e98440b601mr3196980b3a.45.1797186412166;
        Sun, 13 Dec 2026 10:26:52 -0800 (PST)
Received: from [192.168.45.151] ([114.207.121.207])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536080dsm1608699b3a.36.2026.12.13.10.26.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:26:51 -0800 (PST)
Message-ID: <f20bc897-aa1b-40ab-8e5f-836ed41619bf@marulee.dev>
Date: Mon, 14 Dec 2026 03:26:47 +0900
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usbip: stub: ignore peer NO_TRANSFER_DMA_MAP
To: valentina.manea.m@gmail.com, shuah@kernel.org
Cc: i@zenithal.me, gregkh@linuxfoundation.org, linux-usb@vger.kernel.org
References: <20261205185516.587-1-contact@marulee.dev>
Content-Language: en-US
From: Yongjin Lee <contact@marulee.dev>
In-Reply-To: <20261205185516.587-1-contact@marulee.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Valentina and Shuah,

Could you review the NO_TRANSFER_DMA_MAP patch I posted on December 5?
It prevents a peer from suppressing DMA mapping for STUB's locally
allocated buffer. The QEMU before/after result is in the commit message.

A December 12 RFC v2 3/4 overlaps this flag change and also addresses
URB_FREE_BUFFER in the common receive path:

https://lore-kernel.gnuweeb.org/linux-usb/179705376184.2692759.1152091524370514308@proton.me/

Please let me know whether the focused STUB change is suitable or
whether you would prefer a v2 with different scope or placement.

Thanks,
Yongjin

On 12/6/2026 3:55 AM, Yongjin Lee wrote:
> The stub driver allocates transfer buffers and relies on the USB core to
> map them for DMA. A peer can set USBIP_URB_NO_TRANSFER_DMA_MAP, which the
> stub translates to URB_NO_TRANSFER_DMA_MAP. This skips the mapping,
> leaving the HCD to use urb->transfer_dma even though the stub never sets
> it and the peer cannot supply a valid server-side DMA address.
>
> Clear the wire flag before constructing URBs, and remove the URB flag
> from the allowed mask. The early clear also covers paths that return
> before masking_bogus_flags() applies its mask.
>
> On a no-IOMMU QEMU xHCI guest, a peer-supplied flag caused the host
> controller to write device data outside the allocated transfer buffer.
> With this change, the same request returned the expected data, as did
> the normal control request. The same EP0 comparison passed on Linux
> 6.18.66 and on mainline revision
> 28a23309c8e40d651faf4cc3cc9b71458a11b987.
>
> OpenAI Codex (GPT-6) assisted in tracing the flag and drafting the fix
> and changelog. The result was checked with source review and the QEMU
> before/after test described above.
>
> Fixes: 4d7b5c7f8ad4 ("Staging: USB/IP: add host driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yongjin Lee <contact@marulee.dev>
> ---
>
> Notes (usbip-submission):
>      Full x86_64 KASAN builds passed, with no new W=1 warnings.
>
>   drivers/usb/usbip/stub_rx.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
> index 1e9ae578810..04164022047 100644
> --- a/drivers/usb/usbip/stub_rx.c
> +++ b/drivers/usb/usbip/stub_rx.c
> @@ -429,8 +429,7 @@ static void masking_bogus_flags(struct urb *urb)
>   	}
>   
>   	/* enforce simple/standard policy */
> -	allowed = (URB_NO_TRANSFER_DMA_MAP | URB_NO_INTERRUPT |
> -		   URB_DIR_MASK | URB_FREE_BUFFER);
> +	allowed = URB_NO_INTERRUPT | URB_DIR_MASK | URB_FREE_BUFFER;
>   	switch (xfertype) {
>   	case USB_ENDPOINT_XFER_BULK:
>   		if (is_out)
> @@ -482,6 +481,10 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
>   	if (pipe == -1)
>   		return;
>   
> +	/* The remote peer has no server-side DMA address for this buffer. */
> +	pdu->u.cmd_submit.transfer_flags &=
> +		~USBIP_URB_NO_TRANSFER_DMA_MAP;
> +
>   	/*
>   	 * Smatch reported the error case where use_sg is true and buf_len is 0.
>   	 * In this case, It adds SDEV_EVENT_ERROR_MALLOC and stub_priv will be
