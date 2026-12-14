Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265268;
	b=w8pTk0/I7ZmoMuLisQbmYs7lTHLxfE7sSkKcoEvCrw4Mi/8Q0aEvjU0O2qOBcYYZ+xk/
	 hhVb4e7n5k42g4cG2rmqqD/WQMI4lNbMEJTLvRzEYi+1SKpnAKtu/xVbtWaGhTLlOV7iS
	 znEPNwAsCLIbXrN+/h+XIFPbrdm7GYe//HwR51F9dvexsA3oMBKEaMKxAG7UbFzoClIvw
	 EydbNMY9BCBanIeJOkj0OvlWEIRSepaWxrrUNSmeIaAhyeSx21nSSPnlcsNmsodVYXbt3
	 mI6VEDf6f58NaGFHje9XO+9m4kuN5DAHJ24+ZXnDhZYRcqRGrVX4IR+iNXhr26/3pBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5mGCyNiRHuoilkExOhTtzeXlE//ZwGz9YMojcr/gAOU=;
	b=JFw4zXBr6UvV0laJRfTAO4UG9+9nJkVeIpHgrHuOzLU9aTNoIWkw0e5lJbX3mJ6COY4J
	 BfbkaBw6Tdef9eHXJkZcY0OLfyVLEoeV+rgFS7SfSdY0ppWiFHOAdAzXP94Ml4GqfNmqb
	 k3JtTZM0VF2u0g9R2CeORc9/GOjn9Nj86JMf+cz3460WGz7F0pQkvMcQPldYtY16GAPXa
	 6kkWofjwWkVxllP81kqa1zMPBZ3quNDIKCGoQbSZO1LIxbIv6VM/pstGu9gUfeztypY67
	 YLUL1bDqx6whqVrq7/L7Hm9MP5lqFLqeyBOdEw6wfRkWcDm8I25Dpx1c4Py1PNVsJzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8qMwUT7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432AF606A329
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 16:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432AF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8qMwUT7
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d253bb28so33299836d6.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 08:21:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265267; cv=none;
        d=google.com; s=arc-20260327;
        b=D6zQC1ENyWRIij2usE0y0PxYTr0WFwiw1AzNxHg/CHGllcQ9D5ZaNfqxjGDBVjugPc
         opCVRHKK/NE8RB2rYSTghPqEI+bdO8UTBLJ9+UvECByczt0x7ytR5nnUBtSRW14JeqVM
         JNw9OofhnSD96CeWkPRPxbOyXbSOd5OJsA+klbymfgS4eUS15uvbYlfOGPTZnshtG3rZ
         jxgkHbwPofqoIclEpL3iKZFevS8GrC+0Zh1ZoCerkF1yZ7jIKp3uaKEJDmrnFNb0DxId
         d8t+1Zlg3fMiEr/Js93qfS1qJaivQP1U3vnW2gDUPfSNuPZZQiGa5vO+Uj69j2pjA0gi
         9DXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5mGCyNiRHuoilkExOhTtzeXlE//ZwGz9YMojcr/gAOU=;
        fh=m6UdrOQ6VrEdRrWXXoxFUDWnRVNLux1eVO2Bk0JfjBU=;
        b=gHbUYemTr42gmFUsa8yBwElcXsXNQBXs9OY31exGyYSxySAzuKCQzMxcEOG5ifdTdh
         QPfT4rnNiLtb+pddqWeXLgOVxEgagjvCbuHL3ukwwmWues0Vrm9FCaMQzqWaufzR2162
         1mYs8CDHRJS27aR8aD9QZD9EwHYWLM71AgEJ1jrSf7EzMkjwKi4eyhHioH9A+dTsEcpV
         9iTIRCtzaTseZRR3f9yxPYt2blj3nRTccJ9CDYj8e4d93KvPSv2e46UUxbwa2xMDma+p
         Mwy+MHYNUhNKOtHTa5woQqI7I1uKnSWGcbRZRLg0ZGb2kChF5tvl8oTmQDvK/JYQPlEQ
         ewKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265267; x=1797870067; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mGCyNiRHuoilkExOhTtzeXlE//ZwGz9YMojcr/gAOU=;
        b=j8qMwUT7xXkRJ0+L/9/4Pvvo67GnmqWMACGZWADGEERX9UATGzzTrqjyuUUbQXIoAf
         De5kSPOpxna5vlEtD16YET28DCKuMBeIs97eY6NyJVWp+3xN7jAFCr0Yq5l30HIPk8yS
         +1QFHVSyzhP/uMCmrAA8bHbmYR/UPlXoQ+kxIS+WXSH/fHMKTb0cygFjjZTreAtW2RM2
         IPe9a0ma0WBZSgppzaabcVNKr+sFPZLVHYXKsCX1GPv1u1F1g27lxjA1sXba8UN0fE/X
         Sq/+/8czG0c8nz4SkSm1QVIoQXSyewBnEJKH9GURkX2y9r7etbJi82PjHQEBkYG++Q7h
         uKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265267; x=1797870067;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5mGCyNiRHuoilkExOhTtzeXlE//ZwGz9YMojcr/gAOU=;
        b=VmkZwIaN2tAA1QD2uHt4UfIGKcQGFPq485EIiTD6rAzx9SO9VEhWPSrpUScOmpUQ/K
         yWtQcajzTgRUiaVP39/CAWBuHihh6SYAXuRn1TInNLvssHH8cxFCr1QRxyTIHxdeubjK
         DVNmt16lVaFLvF/9XDzmw7TFxkPmLMuuJbSykPyGwoVeOuvwf4LO0i4QFDdiImjrtQQF
         DtPC4lVjWWgvri2+jLB4EGwwZspnR8jmJ8pDFcmbAc/XgEWL03+1gU/woe/I1KkYJrui
         OvdVGHqg0jIiR/+9Or8cOCVK3YPWltAJ87EifgHH4bCwej6t8nXCLFzYwSCcjZXdU0bs
         /CHg==
X-Forwarded-Encrypted: i=1; AL+hErFJbZ5JQdff3whIGJXU63OiqArvo+IfplQtMX8x+KfdbXYV9abXeR4uP5v2+IBqq+E0OHDbg43BeOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWZqt80hQopQz/5g0PefO+Y3thIFplJDeP4BAQ+eHWg9LlFtBB
	a6OLuZFK5w5OpWoHeAlKC1jCP0X+ME42ZMBfYOHVtDD0yQkmsznQm8AcJZGfejJbV+8Jcx6j1df
	8w9NGNp2ihM5Gwiinje9olaZsCRQP2NU=
X-Gm-Gg: AZFdTZcl0VK8cc3LkvaqJ8ZgVD8N6CJJA1uWC3GST27RzCO+kcE5vPCAVFJE6tHUz9T
	031Y44CAAaanDVXSjHy8dKNqz0uXW90IiP/B6MNIkICTN/C3TQ/rIjNmpG7olUpJ9PeBQ8VQaY+
	vnNZeJIfcPDvabhbUJXou0echW4WoszTlQviYA2bj5Ix3xQqwzxOwJ9FnZoJn493fEJI5TuRweg
	II6sONS0Wy3y/gVDTv7PANNb0t/+xVyI5m2c1UvIWaSKeaT77g22+YoQ+LisdU5W5RkaLo4jAGm
	HhKLGpTrodlSCF0cmxE/KNowMqZPmWwxp5kVRsV+5q4pi7e860FhNWEuYVZKsZQ1YCfT5sEMOD2
	pDbJrvGGRjDHSDMkGcFHIEjDHsOAlTwa9H5Mv4xivXMdm1Mxo4poGvi7sOg06BCSh44hp/zuxfY
	aglcimVeQfmmJdP+sRHSFhRDxxokdHqKVS5EBQRx5lSlvm6q+i0iPhf25za7aSh8+1SRcE40fuy
	p2ffi+DujtUGnTZPgMG1NtVXiBp9//UU3ge8A==
X-Received: by 2002:a05:6214:401:b0:91c:74be:97ad with SMTP id
 6a1803df08f44-923fc20c536mr137042586d6.44.1797265267166; Mon, 14 Dec 2026
 08:21:07 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163351.63686-1-ms1qaz@gmail.com> <20261211163351.63686-3-ms1qaz@gmail.com>
 <20261214105409.60cc0af2.michal.pecio@gmail.com> <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
 <27f4072c-cd93-48da-88ba-ebfa3281f8cb@rowland.harvard.edu>
In-Reply-To: <27f4072c-cd93-48da-88ba-ebfa3281f8cb@rowland.harvard.edu>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 14 Dec 2026 17:20:56 +0100
X-Gm-Features: Aa3M54qk0pjQPgw2BfuqpGgYgh5YBbHFJzN5ewYgDOp1_QQEMYWygnhitp2GPIU
Message-ID: <CAJVRaEUc0dVvgOXzK_DhYedUOrQKmpO2vCTvaQPbpMxU3toopg@mail.gmail.com>
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison several
 urbs at once
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Michal Pecio <michal.pecio@gmail.com>, Johan Hovold <johan@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 10:46:09AM -0500, Alan Stern wrote:
> I don't see how that last fact is relevant.  Skipping some URBs or
> packets and then delivering later ones is a bad thing to do, even if
> the driver ignores the data in those URBs.  And what about OUT URBs?

Fair enough, the helpers are not only for these two drivers.

> Actually, I'd really like to have the unlinks done in reverse order
> starting from the last URB submitted (which means adding that extra
> argument).  Anything else just doesn't make any sense.

Before I add it: usbcore already knows the order, as
usb_hcd_link_urb_to_ep() appends each urb to urb->ep->urb_list, and
once all the urbs are blocked that list can only get shorter. A small
helper in hcd.c could take the order of the array's urbs from that list
under hcd_urb_list_lock, and usb_kill_urbs() would then unlink them
from the last one submitted to the first. That would be exact for any
submission order, including after a throttle, where both drivers
resubmit the free urbs in array order, and the callers would not need
to track anything. xen-hcd and oxu210hp-hcd do not put urbs on that
list; for those the remaining urbs would be unlinked in reverse array
order.

Would that be acceptable, or do you prefer the extra argument? With
the argument I'd also make both drivers resubmit after a throttle
starting from the urb after the last one submitted, so that it stays
right.

Mateusz
