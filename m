Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295904;
	b=KDR8vUSJxEKlzwduyRK3IunQv/SGUMFTP9UbBdGeeNXxJNDRxzh6QQxKnBU6NXj/7CyO
	 qFg9dr/9o6vxGeWnZkrdQ65X7+LP3fBr/9XtlNWFPBUkiVJbKqtDIxHqkmhH34tXviq4e
	 +p/w06mG2gJ5/AtkmxDqMmznhyg8ET6KcTQrQhQRRiM+F8gY95xXfj6oJGhWtDrU1Pkdw
	 hvoZrbiknsBIjSw6JC6egETEPBkMKKlP+RHhRlJgAVvaX8l/5o/NPMSJI6aOEh/y1MF6u
	 8ADIu/1c7ChULeYvDXYu9qYye0rPy9KOVl/thY4BdLYq8j9abW9H0Okp9b+C4vtAt6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Zuqn66/ASYPi1NMVcP61CLtWRlPgSuHFChqgZJ7Afe4=;
	b=Uyc1t0/cySZVL91F1xGZU2NvPkp9jI1lnoB9mqkmo2hMyDhyNbGWq3KMMi2NkECK943k
	 lHgUIOXRipxVni8Wu3XSq3hJTN5wl1PgteH/renZ//PyvZ0oClyRe5BfOrZUHcd8LgEu4
	 spHe8SDe9OxNGbPIZaXpZdLTkIyWdMQYGcRNsQTOziIEPhkiK4wtRjFxaJtvU9Av/y0Gk
	 B1Ss8PLSjxbeK+y1g9UMLYe3mkTGFxPn84OJ1xywtsIBivg2eWAAP9AYsUF0Jqt87RjDn
	 0/Tij6TjrisL8kRHKee3QT81C8L/Abd0IyAjRRg6d2tTLEcyFxCUUZXoNZkU7WSygyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psAbt0zS;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4002A606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 11:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4002A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psAbt0zS
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so72657125e9.3
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 03:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295902; x=1796900702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zuqn66/ASYPi1NMVcP61CLtWRlPgSuHFChqgZJ7Afe4=;
        b=psAbt0zSEgX+Qjvvp6bBtiCcJB89v8o8Sx0nf00agNpXcKRmBhhLvkfHoExWsDWHX/
         /TGeFIkhKYSmy+Y2YRsVPHfjxn7SKwr9XfJ4ang98dWLqN6lcR8Tx0YxFWkrng6ltHEn
         D5HUz4bD+uKLeqJcyht6lUb7fZAr787QO52tR5bNAFq2z1uDla4xci28qQMr19ykSfDl
         cZf2deq3f0jMK4bMPswrLhRBOKjixYeRpoi6AkF5ymY90yXID/MEFDBH5ezQO5E8w0Vv
         VJNQD2TC//fT7LxlkA58YwQVJoFdsLKlFyJ0gR/CgToMIywx1E3kt3xgRNekVdCK0fm8
         jpKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295902; x=1796900702;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zuqn66/ASYPi1NMVcP61CLtWRlPgSuHFChqgZJ7Afe4=;
        b=jbWrWzGBNTYyRs0RjV6cGLSVfPWtN+A1dUUG7nje9gCBDnEHxhVQpMrLuXOEkjpxWl
         k7Eh/iJ+Xi+m92F5lFcgeHq9wrdAETNEq4E2ipEPjsrqOuuCeypHfEnKCfKn3H8v3UbF
         /BkuxiVxf5VUDaseZH3nA+te+r4TCF7hdDV+tHu0dCVckLoliapYa5wvsC5Mm72rSauT
         xKo5GvQzY9NiQdZKdNmRaLlWAngLDFaXLfAx63jG+LmgxQDqHGul/wccenaZJL0phJxd
         VC09/afn9EcubPsmi1GYDDVgNZNC+2J4SRYYWTikOKtCKpT8IetJKATfzVmHiHF/aEHt
         x5yw==
X-Forwarded-Encrypted: i=1; AL+hErH498T7CcFcLjxwFdbR7em7l/9SLuMsTGBck24ch+mIuHSuCMgQ0zhQR7IVwRa7/RwSabXL0TaqE9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fm/siwNbi39fHUgZGG1H4JJi9m4oUsUNgdcHmWEOt+qo6n0P5
	Tjm3FWQBYf+g69/Rl6k0xqIN8HPeUwUd9EyVhOfQEQAubdU0LqnXHtoU
X-Gm-Gg: AZFdTZeWLL9TBWAfzEfDAK5hdGmfv/12aN0LIaYZMPSBFere1ZOQZcCl3VsEtcxOw7c
	VSWDcHde4hL6CmIEgyJmfIj4mUqYhl/+JN+zmNidTCOa5iCAT6FOSAiLd4VN523f0kIoeKSqtFd
	xTSYx92GK31LGj617kMBhPmhkN1xlWab9LfOzGK2mUEbZpAhpW6JSzZ23y1MyL/MyaZj2Ne1tJq
	KC7SNksQJrVhsGhb9KkInFLOmPhu+oGlnR2tea3eck+TLP9Nme1TSNvutDaM/jsYWDizNRoaYJB
	7k1yebb04s7V2S/GT9SQzrsSadJYCQ1w5Gqa7G0CojBPMDJwrLt4exPzpkS86NS5/3XytHtyHVV
	LqgLr2nqqKTP/ZIa1j6YTYdc0JEGFn+9ZBM0BLjc4IVXu4z9+nP+2JUsDrXHuIXLffjPKewX+Nd
	e5nxSwjjHdjcbCqNa3eCmedDaiPLADRUyeREPl8nO3VJzZ7G84cz2vXPepAeJB5V+L2JjJsaUX5
	7N90zkRSCvNELuGyJoKGP98D/Ge5jB3BkONm3Q8E+y+rvEZtTjSkQ18gXAHkK9758C8TFZ9BTlx
	3thxZT2pR+rfK1SSK0+B7eN7ILG8CMlCDTnw
X-Received: by 2002:a05:600c:3b0e:b0:4a1:efba:511 with SMTP id 5b1f17b1804b1-4bb8882508emr896715525e9.35.1796295901574;
        Thu, 03 Dec 2026 03:05:01 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm100752235e9.0.2026.12.03.03.05.00
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 03 Dec 2026 03:05:01 -0800 (PST)
Date: Thu, 3 Dec 2026 12:05:04 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: matthew Boyle <mcboyle1865@gmail.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Niklas Neronin
 <niklas.neronin@linux.intel.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: dbc: advance transfer ring dequeue pointer
 on completion
Message-ID: <20261203120504.59ff2fca.michal.pecio@gmail.com>
In-Reply-To: <beafce26-aeb4-4d69-ae9f-74510d603d3e@linux.intel.com>
References: <CAD858L_rFUTS_63uBFb=HytY+U1DKSVtNTttKqXWSPf0Ba4TRA@mail.gmail.com>
	<CAD858L_iB6zkTXk4czOfen3+PbGc2VjBNHio4y42L0k73vk0Uw@mail.gmail.com>
	<CAD858L9Tq__bcFvEUHSTWyA=GQ8nJGq45L1F6vfwtZEEV4+4tg@mail.gmail.com>
	<beafce26-aeb4-4d69-ae9f-74510d603d3e@linux.intel.com>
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

On Thu, 3 Dec 2026 12:48:55 +0200, Mathias Nyman wrote:
> On 12/2/26 18:32, matthew Boyle wrote:
> > Good Morning,
> > Commit 7ee645963075 ("usb: xhci: remove legacy 'num_trbs_free'
> > tracking") removed ring->num_trbs_free and switched
> > xhci_dbc_queue_bulk_tx() to xhci_num_trbs_free(ring), which computes
> > free space from ring->enqueue and ring->dequeue.
> > 
> > However, DbC transfer rings never updated ring->dequeue on transfer
> > completion; previously only ring->num_trbs_free was incremented in
> > dbc_handle_xfer_event(). As a result, ring->dequeue remains stuck at
> > the start of the single-segment ring while ring->enqueue advances.
> > After exactly 254 TRBs (254 * 1024 B = 260,096 B on a 256-TRB segment
> > with one link TRB and the xhci_num_trbs_free(ring) <= num_trbs guard),
> > xhci_num_trbs_free() drops to 1 and every subsequent bulk transfer
> > fails permanently with -EBUSY ("failed to queue trbs").  
> 
> nice catch, thanks
> 
> > 
> > Add a dbc_inc_deq() helper mirroring xhci_dbc_queue_trb()'s link-TRB
> > wraparound and call it in dbc_handle_xfer_event() before giving back
> > completed and stale stalled requests (while dbc->lock is still held,
> > before completion callbacks can re-queue new TRBs).  
> 
> The transfer event contains the dequeue TRB DMA address, how about setting
> the ring->dequeue directly based on it instead.
> 
> Does this work for you:
> 
> diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgcap.c
> index 48ee6a4f9e1c..a9c011194cd8 100644
> --- a/drivers/usb/host/xhci-dbgcap.c
> +++ b/drivers/usb/host/xhci-dbgcap.c
> @@ -835,6 +835,7 @@ static void dbc_handle_xfer_event(struct xhci_dbc *dbc, union xhci_trb *event)
>   	/* Match the pending request: */
>   	list_for_each_entry(r, &dep->list_pending, list_pending) {
>   		if (r->trb_dma == event->trans_event.buffer) {
> +			ring->dequeue = xhci_dma_to_trb(ring->deq_seg, r->trb_dma, NULL);
>   			req = r;
>   			break;
>   		}

Not familiar with DBC, but I suspect you actually want:

ring->dequeue = xhci_dma_to_trb(ring->deq_seg, r->trb_dma, &ring->deq_seg);

Regards,
Michal
