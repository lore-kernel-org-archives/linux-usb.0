Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161521;
	b=T3vxqXx3JLNZjgs/1h9Yw9P7mjrkYJ4Rlc9LzMDGFvesTuf/QaQqH9+aPIZMIobmCamd
	 d9uB3f0Sq+Y0YIx5Z979qLluK+DU7GLd8Qsjckkb8neSsJvPcl85VjJg5Yczt7mJfVMaM
	 ie7by8pXRscLQedwEWQ7PpMjCsnGkD8dICjS4rI8hSiDZrOoAJykIXhvym23dprVqsN2P
	 CK0AAz9Rm1iA/2uKSyi/TXkCjCjtj7thMcNvzWW8buV7ai+zgcfrIa4+uBt5035Rk5/5k
	 2hSH6ZgouZBUlY6xZ0TzP1wdN8YWGZNY88bQvtnUy3QoA+k3iUdSxsXEIAMzBEGCNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yuynsYHqJ5FofM0b1iBmJNZlgg+GwQZFeXM/dlUy8no=;
	b=HNH47OeeHViKAMetLE4NQnfm2hQZCpKNQZj46/xEST0dxR4UKUD6EQhF1cXdA61ssUvG
	 BVt9LiEhRNP45cVnu1p2LuQB6P7mTcoeYAkmLufV4LP40OwpAaBrQabQJSX/SB2XVHdkl
	 nHTC1MWH4JWHAuHrCDYPPWvPb0X3QcJCGsJePuPFByIfXXfsULSNlRqPhLmItD7xKfeoB
	 MMIoUqakky4WEs2jdCDOiBaMvPJHgZwT3DCxxgjTKerg3Fi5fadhiJ10CgzqGBsDQ7H0y
	 mkFXjBCfwt+P2qf/kmMcSkQNNrbXdTLywkD861IJmMw/w/bSSXgLHpRVr4ugS5t7VJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVfJAGPi;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A010D606A32E
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 21:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A010D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVfJAGPi
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso5700990f8f.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 13:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796161519; x=1796766319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuynsYHqJ5FofM0b1iBmJNZlgg+GwQZFeXM/dlUy8no=;
        b=WVfJAGPi1EGv80SLho/djqJfRjYiJqaQYuAOORb9jnEdhxjsACae9ITsSu6z7QV/SG
         AJNLLyQDQcDTTsTgNivbtktBAKheaANzDNH12QSWhXl9Q5U7ImAVzv2daWnQ1/EWaEwz
         7Kd1O+4IkRwv7KJ5Rfk+YUztT5aNxIXhn/xqINOoTFHpYnSJhvbWXn6ZFGjJdgIaUXzu
         fqM+D9KGBiHiNeoIK0JbH9m8sKbcmHJDNOIiZlPRgTPQxK35Xm2qqj2sfncBhOt7c+MN
         UjJi9egpSJWrlHdQDC2EriuCWVDcYK3Q3ZYV0RtJaqE59ueb53HCurjg3G5krFatxRPr
         jUhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161519; x=1796766319;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuynsYHqJ5FofM0b1iBmJNZlgg+GwQZFeXM/dlUy8no=;
        b=1V57JRPcCR1IBhGxoPZVe3FBrRClxQWMVXTBaS4BRxgGVVyEGbWGnYGYfsLhzDzhlo
         LUInVux/l+iN8voD0mtBVWVizTDNn6C6eCs3qHpZsvUjfLsuFU7AKnkqniLohlE/WSkx
         +DWjsC127wpKo1HgbCSWkBs/7y2rrRz3LKeas+YfMln0GBArGSG9CcBEDkTRCb++fZGg
         9u1x4dN9hvLGk9nkxVr0Bmh6ZU/e1gALrm30Jzsu2/pZZes5sepDbGpGj+rxZ43dvizn
         AL037ncvQIrV6R/m5EFmimw7phVrO1IIV3OgoIP0JUCnCg5/1OldSyN+9iZXPjnbRFef
         kaVw==
X-Forwarded-Encrypted: i=1; AL+hErGM8ANLxsHc80PyrdwKEVPihl5nzr3Ztui/GxnKbegyFUVJcXp3zVtevZi7vuCSPcB7UStiUQuPFic=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CzRMV+jRW79QJRTEpFHocY6b0m4PBjdO+eOdhoW01/Xp/DTAy
	J9bryD6HZbG9MhCsP8VHFgiKThxARKza7HoQ4IudGA9/lH1eWd4pDkCB
X-Gm-Gg: AZFdTZebbBX/Rq7LCpk3cCdY/zyHK/3wSOb1ds6ylnF/XTjOQkLi+FYbDMdvbjKHq3B
	Lh1oFc/LG69+j7w8yQKihMxFyD5ajHZTe/aG7QtMK8+9PYaOq8crhOeBbDN4ZKdGetSF6//WXOb
	wOXxsA1PavQLV8ncdZKxN/GMJitLAdu9/xEEVaa3RRMF0PNSDNRLUjkpkUcg4JcG7UqWULxA8/y
	nY2YYTdVaVXBn3QU7KjyP9NqTnTUHQC8y2ycwmz3GZN1bANODkjiLoEvGYWg3hs8tFaQLx1GmQB
	4my0jGDkl1PZJ5lUtodZh59Qs0hFjKiizqjABrF2nWXp7/y/LYm8wobCotwrq4fG+DGqWDfXAa3
	T3zrduYm9bcEmcSc0F5cChVjeHCKG93Xm3hVi7DfBzLaeCsMF6Cq51sMstbi/yR7hEa+rT9L9y6
	e7NtRDfOS4aNGrMEyFbjT6jHxEa8hy2+RrRnZ+/szP51Wee8dVyHcAuzbipUmAIHxACQwDtSbjq
	xUpIS2ig9gXqFBUP1LHCZES4DKbMXfCkUZHf2xWWrAPRhS4h3Qqpe4rFTGcTGHX7zW/xwMrqclR
	ffZElU1vm4+QaXwZFsAuOQ6WX/Fxmsi5jxdXBg==
X-Received: by 2002:a05:6000:2893:b0:4a9:6c58:1799 with SMTP id ffacd0b85a97d-4aa56c442f6mr85439625f8f.13.1796161518940;
        Tue, 01 Dec 2026 13:45:18 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm70604357f8f.7.2026.12.01.13.45.18
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 13:45:18 -0800 (PST)
Date: Tue, 1 Dec 2026 22:45:21 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: mathias.nyman@intel.com, stern@rowland.harvard.edu,
 gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: reject bulk transfers beyond mapped
 scatterlists
Message-ID: <20261201224521.11feb037.michal.pecio@gmail.com>
In-Reply-To: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
References: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  1 Dec 2026 15:24:40 -0500, Artem Dinaburg wrote:
> A bulk or interrupt URB can request more bytes than its mapped
> scatterlist covers. count_sg_trbs_needed() counts only the mapped
> entries, but xhci_queue_bulk_tx() queues TRBs until the requested length
> is reached. After the final entry it continues from the last DMA address
> and length, so the controller transfers data outside the mapping.
> 
> A USB device can cause this mismatch.

Which one and how exactly?

That's a driver bug, albeit one which could conceivably
be triggered by a nonconforming device.

Regards,
Michal
