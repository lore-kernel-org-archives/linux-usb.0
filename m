Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666811;
	b=5WvJ6xPSHaGbbQTcgxHqub59CqKqqEqSBmyXXctew1v1unPPfqe+DrkRrOQbYo7oni+U
	 +cATKoiXFyUSF54KGQ77n0zRV6JeVFFHyQeao9W/xhVgJ8sy5DNwCcbFLgGWopD2c3H6p
	 8QXt3WIeLBo0G9WeCFAon12yIxjBiyvR6HEYgDXZR5WDGpjgU8d9iUQEy7Dxb8JP89oeI
	 M+e5Dm/czCopWWEhcc9yFRoqAwnR7MyYXcuPSHBHc+cXSgkz5oRJ6d/3vr+OzK6j4/yBG
	 luF5nBddtFWsKileJoZlxwYXYL99j6zNuhBYpTD67aH5Pa5mbzaRhcomdN35//4vCxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
	b=AwskndubULdPdKzTs8T1J29lTgpohtkWap/RVb35wVUUB3Pb/ZfUOKeC4jCgug8/EkMH
	 MUHg4oPPgDvEis1vF+Iv9qiewXx+BF32EGBBt0GY/3bFJklbqWtpcPYIjOg5NBXy/piKG
	 K7+vT+O5pk/BYTJRg+nxKjdxgx8OVcCkknrg3Q11kcHtmQ2270TivOS6ciCD1lv+TFSSF
	 zEgjLZ9SY3wuVSKGAP3Og1eo4DFtUsROLKzACBq/SralN3tULqY1NOSQ7oa8l2U7BpK54
	 5XFibMsprY3XcK4zz3DVrBrKtrQtuspGAHZRkPvmiO3oLF2wuUbvy4vmuaT/DqjkJgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xQDW2t3/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAC4606A696
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 18:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DAC4606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQDW2t3/
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57cc80785e0so1413584b6e.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 10:06:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796666810; cv=none;
        d=google.com; s=arc-20260327;
        b=LolTZrQpPHE4oBH8waOGz7cBTJ40rOoqjTwGP3+/3nQuOQk2A0bpjvjSy/7tGow1jM
         vhPruwUezop38n7qRViDEdC7+A+u/X97r6+PrL+o2h6kxOQKWDyrXCZmj+TYam0nbLE9
         iPN/itmsS3NNfkqkmPDkpK19BX7d0pA6mxGVSEA5UcDfSnoP0MFWknnKbXAIqsfoej8n
         nOlWz2W5bkPBBWMJ2x5/shOvZLY8fAsf1SEW+6vlcMyqqwJcvirKbC05yjDY2wBLmtrs
         pTX4lTC+B0BXq6ZWlOSlcQP2dxBa3m+SUZAzXaUyRdLejvA+aslwV7gE/BgL0mxV97AL
         W4cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
        fh=LQkkJChxJMDc61S1YfphdQMEJiEbSGL3K06hMmTkFpk=;
        b=LNVzKgpkiKKXGbthhP7qKBgPkEUyYui9AKXLZGxIkkVcoZhQ32oYP1FTG3rjqWxwxV
         2xEawj/YbmTOixFY+chcInLnrJ52qrfDJfbNv4KoiFRxO6tTZMXJSpw2XEP2IggH4xC9
         WvKB4OkD90xgx3gTEgkglNUE0+BN5FMxkLNheGRwNdJhcPOV96pd3pJcgbmjLga6oFnZ
         gdPjFTu5WomnxdjLbz8Zc9sZbIUXWZxEs4gDg+f6IrCsCUR2e0e1Yj2woVDVWjxlMhSh
         vIhmOJXIcBJ/5TjhUUacz+KWO5yZ+kfwsG2sEZ245XGabGuFEO8KLpmt2PC+URttLH6a
         Vg8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666810; x=1797271610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
        b=xQDW2t3/thBnBEMJJANh4jrqoRNjl44Qg04lN3KR39I1cn3lIgYNl5Zbxxj2fULE+O
         bknHgz/bDWYOVUpC/9gv6vsH3e8uHvPUs5SRPzipqhuJ4eBfusueOuesUPy1CJFTMHiS
         IzY2wlfEYODsMQxnmY/xH01VfH6yaSb/IZV6c6jEtAOYBcO9KkTJBpMpPjywkEM9D9Kl
         1Z5YPWgz4lOCWSnmFii4TXkckTUXYPWmkmEMkQrx0A5AWOiopSNAM109vGymGXNBpZfl
         oygVvKL+63VZDq8ew2djZbwOn64vGdwOLZkEJ4LeHvbz8U7DFa1hU9aIwcYA/WrXTaXp
         7yCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666810; x=1797271610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
        b=qVf2WIlQWYd8/Q8C9CN+B521hKZN/HWaw4hJBGxSKOaxB5uA2C89BjovbDLwfSc5Sd
         i5M920XyKqUYLSJa1tRMe0BLKSAXOj+rpq6n/NKsiEVNUPlVIvkRsgTD0QXBDRt95e66
         cHpp0zrjQq6YjO0ORcmR+jUMtcR6DvbJIOcxNN8jkS8OoUW6oOP6RBbl7isghlV51lUz
         NGvacEsZ13nIN3BzFNRqGKE1c32Xp+6aiqoFUqaLopGvLiS1xaZr/wU4WQyPylIQgeiy
         tuJdeaAjGhp+XhPtNWsj3UjE4jLVQha+o0/4bswuA5AxcAGgQBqdFa+OdgNfbBVyKZwT
         sfHg==
X-Gm-Message-State: APuU4Z/yi2ZXlhCl7lGpPLEzjAZAaBVYBLEPGAhkRDEpnd7pqd0yiX02
	CxTilVl94c5Vqcm2BMhdku6OMWoEB5USFFKyE4jztWDKKMeit1sKbp7iRJOft0dvu2gi5P4/8Ug
	NuiJLkJoaTrMvvWWPerrXPaYg3jvLMD0=
X-Gm-Gg: AZFdTZdn9an5jpzBSlcsQ5S4sEoiaKogr991XAZDw2ccxXp2puQAmBlX8l/1ckW/led
	ip6LQor6vfj6S/j5gTc0HDvWaoNgw/tManB9czFxrHDxMOpDoFWFWsP3rLoz3hH6O7WsVr7JfL2
	wmGE/MuBxvOE5H6rMDOg1zHyYiNFXZqb9UVX9nLuj698bJvRKHegrBtuBS5Qd7yG4u/Iq6883Gv
	eGkPrPjLtYP7e8hteBNHDcP6Qw/9dnyQSHiZAhdGFYiFMZkL1Td3QKwhH3uBA4vxz65+MoC5hgG
	gzMOeztWV6fApRFHtzAj6j+hRx2Q9CksSg8RU0KyKQ+VMomYuuBMXoUEtM5W1czWzq1tsBpVkx/
	mIn3bL2bkjr01phgoSLLihgaOGDqcE9E22xtt
X-Received: by 2002:a05:6808:2396:b0:4b9:e88f:89dd with SMTP id
 5614622812f47-57f207d6c9bmr9665499b6e.43.1796666810170; Mon, 07 Dec 2026
 10:06:50 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
 <2026120724-appliance-resident-91e6@gregkh> <20261207135109.fd2E52qu@linutronix.de>
In-Reply-To: <20261207135109.fd2E52qu@linutronix.de>
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Date: Mon, 7 Dec 2026 13:06:39 -0500
X-Gm-Features: Aa3M54pXUuMvbw9QbyvmPEeyi8FUdozKnOeteY0y4ntHjP5VTRaokxsRInbAQGA
Message-ID: <CAFGKm+wSt--xmGSVKTOq1WrRCmMLXXF9VASc8yxxS9gAn1X37A@mail.gmail.com>
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Greg KH <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, nkapron@google.com, daniel@zonque.org, 
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr, clrkwllms@kernel.org, 
	rostedt@goodmis.org, linux-arm-kernel@lists.infradead.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg and Sebastian,

Thanks for the review.

1. I found this locking issue on specifically PREEMPT_RT while
manually inspecting drivers for locking patterns similar to those
mainlined fixed by commits 8d63c83d8eb9 ("USB: gadget: dummy-hcd: Fix
locking bug in RT-enabled kernels") and 09bf21bf5249 ("usbip: Fix
locking bug in RT-enabled kernels"). The existing local_irq_save() and
local_irq_restore() around the completion callback in pxa27x_udc
caught my attention because of the similar context.

2. Regarding __must_hold(), I can add it to req_done(). Since
ep_end_in_req() and ep_end_out_req() now have the same locking
requirement, I think both should be annotated as well. Does that sound
reasonable?

3. The original req_done() already drops and reacquires ep->lock
around the giveback. As Sebastian pointed out, this is necessary
because the completion callback may queue another request on the same
endpoint.

4. The change is to use spin_unlock()/spin_lock() without explicitly
manipulating the IRQ state. This keeps interrupts disabled during the
callback on non-RT kernels, while avoiding explicit IRQ disabling on
PREEMPT_RT, where spinlock_t is implemented as a sleeping lock. This
follows the same approach as the two commits mentioned above.

5. Regarding the patch
https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@gmail.com,
it would conflict with my current version patch, since
ep0_end_in_req() and ep0_end_out_req() now acquire ep->lock
internally. I prefer to preserve the existing locking scope for EP0
operations. However, if you prefer its approach, I can adapt my patch
accordingly and adjust the locking of the EP0 completion helpers.

What do you think?

Thanks,
Xinsheng


On Mon, Dec 7, 2026 at 8:51=E2=80=AFAM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-07 21:22:04 [+0900], Greg KH wrote:
> > > Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queue=
ing")
> > > Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
> >
> > What about this patch:
> >       https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@=
gmail.com
> >
> > ?
>
> So it seems that the error case pxa_ep_queue() removes the request
> without any locking. I would suggest to add this _here_ since we get rid
> of that local_irq_save().
>
> Sebastian
