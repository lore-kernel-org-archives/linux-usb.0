Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823356;
	b=2tYKotJjxRNS5MZJ7PLlGUS+4S2B9q2JOSOyBFbaqbVqIfOdXLbwkotqTLD08DN7tYW6
	 g4/a+GZX3ggi3hlo6AgWza2iIgiWCCltDF0Uc962/l53VmMkF1Y0c1Biw5mO26aPHbMhA
	 Xk1PvVKK2wLiTJIp7Ad91jKHFgefCMstWjlzrnJt68Q+SNcETjtOJzb49+rb00UJgZcQg
	 8o0u7VupPwUCvr9PKNZBRcmVAb55DFav1Z69PWFT5BuMYcBxgkMQNYjtig2uKmuyyKvFi
	 G9UDywMsZZ+1nFTRYO0J7wnA1lsIQcfInY+3UQeZENUqCvbVNCQPbRZyILVEis/dBdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=l3x6QYcQRV0rfPgMe7oe9p6SfloL87xk5EPRJBJPz+A=;
	b=VHAY3SV1Z+CB8ok/+7VwRpCvbLUv4wQsbgyRoEK/edVTY5YKm8gi+q+ICnrylNYjSqlo
	 fSYU886Vif3K62o6pK6mU3VMqdZSSYPqRFrCaYlB9MoRVUzP1tBpABldl38amMF2Wwsq5
	 cjbwkUO9C5edGIB1p5E2BTbzWieQRotecSA+CnkeNFBfcnsK99sHr12rVj4zVdaEFFYwz
	 k5nU0lcx7Kb8GfRW5wJdZfnb/hYQRc29Hzt6olq+9NfR2Eq0fu0VIkF3UvaF4jYVccpZm
	 PEEWC8A5gJ9UMwxWjyyLffsqLGAa51SPpxJDj5L0io/FWR8kblkpFAnnpmWEFKSAelw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqSFoRBU;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249D3606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 03:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqSFoRBU
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ccca948203aso1594492a12.3
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 19:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823355; x=1798428155; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l3x6QYcQRV0rfPgMe7oe9p6SfloL87xk5EPRJBJPz+A=;
        b=RqSFoRBUcZtx4tdKl9+UXHhTFg9ARfIGtb1by1q2/AEm7WVrzF5c1ceCiUxBYoCKLj
         mLEoPJjbxfkl65WHbEPlnUUxNHyfv6I2RkIylmoksn0V3auJqUIauVps2/vKrkH+hZp9
         emy8htaBgm7mxTcj65h1e4XzsPNIxYu4BU/lCCerlMP7xq1EPE8zy3oIoLtiob772yE3
         SXBsmx8mmOR/jJLjn8yhJYEbFMjR9DNGrI8zju2iVYQwIeaewIF1zH7gFascwkxwwz9u
         x3mBqex8KTHsLeptJoLCTUxYJEMLql8XPr8tIDNSTMnO9wn2BTc9xeWVutrkygnjmqmf
         E49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823355; x=1798428155;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l3x6QYcQRV0rfPgMe7oe9p6SfloL87xk5EPRJBJPz+A=;
        b=MpWEcvS/ZWiFQaJt1QFWhboXdP1fY3U1xtrQWEJd50ZDtj+SrjtojL3ujpm8hoQkcF
         vprOKDNl9OacHveKPymCgG7ZbfUKifkahbUgOv3GP9edxeT8Leq0FTho6BF+pqCF0OXE
         FDZb6AW4SOkEuOEAMStbJ9z5wx2IfblxiM1uZZFjpZlW15VMFktTqEV8F95+EdeMWv/p
         3pfqcp2S3F7G5/5ruiXhnXlfHkas1wMHtNlDRCGWwoxACXgv4TihpC8X5IWrkDyrh2XO
         /qY2jt8cTk+CImNKD8wK9aoTItqB+0TogLHLC1mGSSOcPnpY6qgMN+NfxatVoIVOTAfY
         qTZw==
X-Forwarded-Encrypted: i=1; AL+hErEF8uzULqWttqaxP7biLiItLWnvruQUzldnRU4idu50XDeCLE2HexGp2rjFIswBTSZ0VY3QqDGHO/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnBfJko1NWRK8SqZmtu88TrzIVM9/LWH6fQCBj6aNifPUz1n0z
	2tox/0egOVq5cpk5Pb75TdnOfifvM9zMZz9L59SFmDBEnYLGgORvYO/f
X-Gm-Gg: AZFdTZcaZnnPMtPSxrdyV/OWV+hisSvbsuZKtZVm4fm3au9Nkf4vNdrf9Q5M+FbxjWp
	mKVSolJCkBQvJasrSbZKC5j9uSBIislFisqPP/0KpTtyJkYMaQO0nQGTQ0oJWjgfVvBIjZngYeT
	NJO4/8ipOikStVLQCzU41PZRp0o8krgjNZ+uW06zW2F5PRxWZGh2n/NW/1zPwvZI/VCwFX8B2FC
	u4D7pmy0odqVLW5ZZsrXpenowCXGdlO4rz4ITG5mMTefphPHaX1F7xFf4Ylsf6BzDEIQpYTor2e
	8rzNSrYYxZhuHRF3tZUS6RvQRIhlwl6nZN30HGRgmm2SDHibCLS+pvswLAFj6jrIbqICkoUfpl4
	bo+jJPEPw/gmpTBrPrv1CLIufyxRI0W38okrhcRL9Puzv/27YsyEBWeKESwDYKG9AcRzhI9gznE
	EsxekruXOI6sU24o0FUBOypCBwHdNW/l7E9trZN5MXnYPq+LPfQu+5pl2CgBDUFtIYgsA5mF4OZ
	gXQrbezIaD7b98bHkDUfI0k2uN3PSjGQQ8j9h1BC40cekp1ornzIr6YI+1L3zEBy0xQhjpbdVyE
	L1AKJCXa+881vnApxxer0WKBzxOUn/plDzbIObCvy36rNWrxrqNlM3jGRtXWcGu/egzDlft1KnP
	tQvOnBbaakFHAIREfilVhqNlEelN/ei/pKkjIdORxScOyKQ==
X-Received: by 2002:a17:90b:55c6:b0:3b9:c092:a4c2 with SMTP id 98e67ed59e1d1-3b9c092aa33mr3514406a91.25.1797823355488;
        Sun, 20 Dec 2026 19:22:35 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm3661329a91.1.2026.12.20.19.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:22:35 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
In-Reply-To: <sashiko-outbox-278902@kernel.org>
References: <20261218015742.2804569-1-shunsheng1218@gmail.com>
 <sashiko-outbox-278902@kernel.org>
Date: Mon, 21 Dec 2026 11:22:31 +0800
Message-ID: <179782335112.43049.17557147248369854718@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks for the review -- both issues are valid and reproduce in QEMU on
top of v1:

1. On a down FLAG_AVOID_UNLINK_URBS device with an orphaned skb left on
   dev->done after usbnet_stop() cancels dev->bh_work, unplugging hangs
   usbnet_terminate_urbs() in wait_skb_queue_empty(&dev->done) under
   rtnl_lock().
2. When usbnet_deferred_kevent() re-queues dev->bh_work while
   usbnet_disconnect() is draining kevent, missing a trailing
   cancel_work_sync(&dev->bh_work) leaves dev->bh_work running across
   free_netdev() and triggers a KASAN slab-use-after-free in
   usbnet_bh() -> skb_dequeue().

I have posted v2 addressing both issues:
https://lore.kernel.org/netdev/20261221032225.43089-1-shunsheng1218@gmail.com/

Regards,
Yaohan Li
