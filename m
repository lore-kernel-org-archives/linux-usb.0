Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062736;
	b=M6KLB/YONEWGPmYX8JIzWXVCYaK1EqwzWecXHh671X95O/Vm0OTFsSC2RSr0OQBVnULK
	 c+9+tMX671IOJA2+QpMw26XShEg5881B5kcSXCNoHE5539fRF/arSh919Oomv6goXX8KR
	 zKw9ugEcvp4bu91gYNOPXanB9Olp5UXu+Tpo3ZOcZxBXeXDvmdpPvmwZnEGVA0O1iTs77
	 EObI5HIFei6XOfwQ3+2az59WLq5A71obrh0tbPb84pwOPgj5dtZIGuORtj8txlmt3hkmB
	 pYDnWBs8DC8rgCshtrriUIK3jbfbe747jOn1BDVyalATDBmwB7DIqraAck8vrBKLYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
	b=E+ER4eFBTRzkAi3hJyyCo2dTgj6Hw5ktikxW6UOLu2etgSKRxOZSAUBicZe2kVXZUWY1
	 TSEX5CbTuXP2QM+DOJ0ggl8NS/S8mbstJ6TtsK57V8NM6mKgSxlUY1JFN8Vp9YDjk0oKm
	 LqThHVFdvadWTfxlfCO6rickHGdfUGOuE/qHNXGs3HNiACNQvIeDUPYT9D/uBovKNtW7/
	 q/5QPqmZX+7Hf/p9IGmDND4+1IvBGeXrNTIl/fUaZXg2PA810R5J4845pzS7SIVEYK5sj
	 WrkWEoG7lkVPDbEA6gBdCmzmzdPkSqKkZf9CABgZObFJruqOnPUuVZTE8OxkeuUxjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=hWPFj72e;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48BA606A325
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 18:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48BA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=hWPFj72e
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2c8141dc6so5666828137.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 10:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796062735; x=1796667535; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
        b=hWPFj72eNeH78Ils/u3HWR0xJ2ItlVvX7SVGvfsKZLbE9kCTUYrgKZyqmknxDPgm8p
         HvANAvA2c/gDgve0dmF3/a7ztYXXBkZsQI21vmZ0je4P8z2zUFZChp/QLM+lEU2wPS+1
         b88G3m/y5L//K3olf8LgTmzzcCmga1sSfqMdJFhJcBuI3mV8GveBFUB8Fp/FfwbWdIqX
         J3DZKFWIClKRs5fHbgHFpQc/wDpc0jFpiovBqXg0vxO6z8+Txce8sydqxpDvEITDBAm+
         DU1BkhTsNOvGHALMCDvso0ioq97kzYS5yUrAfVw5r63ql7gLE3MJraWJIAhQRj9NXN4x
         WSFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062735; x=1796667535;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
        b=K9q3TrYg8qaBcVZlD/gipEu2cB8mJ4tj6hHiVCSeD/kdlq+zt7McN0yFTf6A1yATUi
         cFi6Hto4jCW2Nbym8VEgo6/pVutTRUq/+vHNXXhi5LGV85IV1K3nFRKtY3Y6gZWDEVAk
         Ap/X9cw5B7nwtbWmjMaesG70wbx2n5pNPPTs8rAhrF7Ugzv8e0Ua3DVYYr7xhfJeTVYV
         bFLJPYxj1WuI9Y+cQS4MWVgWs2OlN0ZoBqgAF+COHzm2zQ9/XRUZmqIqB85yo8TehQv9
         6U8hiDoWWukjopNiUZbWipOpvvcjiCxueFBOzI8CSHSeM+GiraKr4iVAK+obJk7VqAR0
         Rmdg==
X-Forwarded-Encrypted: i=1; AL+hErHiZvybqDo+2XGS2dUb/iS4iyF1DVW7oEpJeZ4wce1oIVlZK6yP8rJ7IeBacVKnVakIyYeJzRFyLGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XE77NRS9Y/0QroSgDsDXPlL8hRk54yBscc7Ayh2fsBwxx/cpw
	22mHTQazYJ9xVPWqGo7fi0PBnHM8gND4HeyXWRkSjDaNL+JBlwdpML4VDUUw58Ov82SThRktRFf
	wbrn8Gw==
X-Gm-Gg: AZFdTZeJT/g0wAVpQ9mcUwtoqf/BBzyvipc4X1cP9G00UUuHOJx8ASwNcyvtlZiHsoh
	vE++4wDp1eYAnYeMqvFKz/tGKsT2JhPRWPSUXCIvarmKcy3PCAcBeOIGdLzhuV5hxFUGzOT9ZeY
	I960AzFUi7CbEB1FQ6ZP/2ScVwy6JGfRwj772jS30YTXpTf3tWzy8YA1TN5WG091qZsx3D2wSed
	Ri1kKy4A40qJcllAvD2IW2OSKHDJmYEpCIJtErZKQ7kRpi+eSETwgcZZ/sZxUDX0uBSCjLrIcGR
	ZuAMvex140PmbMLyApZjp30sHn6bORHg0zFXuE4iT+zKU2X0vhE5R2LXPweXT8fMv6+VT1HCRID
	DFcT8CVIfNKNGVgn3z+GjGefkax3xPMT5bH/0zFQIdV7Awr9f5GUaTWviO93LRShwPhWgy9kIEE
	lzmf0JeefwMVqeTPJ0Unwys3Z5JYM+5WuNyGrOwh9UOANiyzdNbmh5tzm5L7lw4DVBvQJzBlBFa
	EzqfhcOkedY9hMvjXsv//vqsmjRMwjx7OpQbYKvl5dIzNIrVzK9uAaNXMXPidw+pokjHUXPzYqh
	mMXo90gJ6RYrS/WlHYbCWRp7QW+sBIELZgksVQ3Nj+eC4SmgjEtSxvrbM+sDY0y/XU6rL94N2tg
	U1ZV8FIuYCjGWc8Y5ZA==
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr22462589137.14.1796062734302;
        Mon, 30 Nov 2026 10:18:54 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921347a0b6bsm297000166d6.1.2026.11.30.10.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:18:53 -0800 (PST)
Date: Mon, 30 Nov 2026 13:18:52 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
Message-ID: <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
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
In-Reply-To: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>

On Mon, Nov 30, 2026 at 10:48:56AM -0600, Ryan Brue wrote:
> Commit 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks
> with interrupts disabled") made the threaded mtu3_irq() take mtu->lock
> with spin_lock_bh(). mtu3_req_complete() drops the lock with a plain
> spin_unlock() around usb_gadget_giveback_request(), so the gadget
> function's completion callback now runs with interrupts enabled.
> 
> That breaks the gadget API, struct usb_request's @complete "will always
> be called with interrupts disabled". u_serial's console relies on it:
> gs_console_complete_out() takes cons->lock with spin_lock(), and
> gs_console_write() takes the same lock with spin_lock_irqsave() from
> printk, which can then interrupt the callback on the same CPU while it
> holds the lock.
> 
> Keep spin_lock_irqsave() in mtu3_irq() and disable bottom halves around
> it instead, as dwc3 does in commit 84918a89d6ef ("usb: dwc3: gadget: Let
> the interrupt handler disable bottom halves."). netif_rx() then finds
> softirqs disabled and leaves them alone, the completion callbacks run
> with interrupts disabled again, and the softirq netif_rx() raises runs
> at local_bh_enable(), once the lock is dropped and interrupts are on.

This seems like a strange approach.

Yes, interrupts certainly should be disabled when the request's 
completion routine is called.  But why explicitly disable bottom halves?  
And besides, doesn't spin_lock_irqsave() disable bottom halves already?

Also, why should a networking gadget depend on some particular BH 
setting when the completion routine runs?  Different UDC drivers will 
behave in different ways, and the gadget driver has to work with all of 
them.  The only real guarantee is the one stated in the API, namely, 
that interrupts will be disabled.  If the gadget wants more, it has to 
take the additional actions itself.  The UDC driver isn't responsible.

Alan Stern
