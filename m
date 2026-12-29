Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515761;
	b=LlJ4repZmVZ2oxsXf6VEEH/t6daCPRuoLyOLhIyvAFOGYBKGZ1QXN9w5aUQv0AxDRBZu
	 CQU702gaVERw6JRddICgAVBUvtJ671I3vunSfEvoe9/0G0lm2pgkfwOCSAI800X3n8NB0
	 FMdpo9qhy64t2czUQ7/tPQv288u/t41oU8fudQQECOh+1QYTnK6bnZ4Kx6rjGSjrjIlJg
	 YxYBiNWLV5D3ZzpGjubFcm9x/3ULQHOiTzzetQvTa16PSrRZwwur6+eanYFB9QmhD5sjc
	 RZtQcxdWc6/QbJEfBELFyZT+ANZaoWyiT1IzQrZjM84OlOi+ns1LMNm5ML33mqCvymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pRcaSjr4agexch7d0gwFrqXBPYLSxan0FAigVrgo75I=;
	b=zWVLcP34F35KYeEBAFYsFHITLmzA+SLhQHEqyTqVCgrA6WppiFpAPR/agIn5Rh4ewl+f
	 oJp0rFQvPO9xEJ9CxcyZ7+77Aum53UvJzTL6jGF0RIDhBU7LM907Z8xLilMqjBBHOeY6C
	 tep2Hv9KrZ36hayVvox02m6OF0pL93yxoGtOkuBXSnFb7bWuLPZTqfLRMrLINk05r7GsE
	 Jxz6wkGhu9iIN2MYGLVEsnTkFu+DQUOsxDkhuxOn7NXPYSzWXufrhwF1Dt1uyr39Mb8uB
	 ztiv7BEWyg/gn82+IE160on2Ary6TU+c/lJD+yyisn1rIG0tL3rO1lZNjejQasSEE7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=cgWp1+MT;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9502A606A335
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 03:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9502A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=cgWp1+MT
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56081eabcefso49118891cf.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 19:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798515759; x=1799120559; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pRcaSjr4agexch7d0gwFrqXBPYLSxan0FAigVrgo75I=;
        b=cgWp1+MTTtY/EzX2+EibMwuEjxC2jHlNxlzA9M7e3OVlLOCUlEdVCeHSTdGuU+heOq
         i02xHQaKblg+sXbZKO2f5gkyTu7ok6pjT+4cq2hu8a36A+iUyWHf6iCR2jkQuRiDXaFZ
         mW5TSM7z70mzvoFwDQlcxtc4zQSPmNOtMUYDZj4XepAKdyeYe6xwnRZnVpffgLJm5k+/
         AeHsBnrTAf/xJK085Tu/sI4OKx0r8xoupP7yp8LvstlJxK/TEjfmkltC0fJvXMRazqBp
         ay4K4ea84PlWSL8Rv4smBJw2XvVS9PWL8VAB41OtL0E/xEtVuM6bOfCpaweLKyROiZOz
         chZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515759; x=1799120559;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRcaSjr4agexch7d0gwFrqXBPYLSxan0FAigVrgo75I=;
        b=blOSWJjuutG9l6Jf7itmXqoE/U7OxLg36Njosbtt1R8Ei7DnyHY0gHib3V4FnNJ94V
         UMqGOdN2yv1R7NgP32Qerq9jwI/DmKgw0/juoPhPomTZ+pIzXgiZPf26euj3COYZMICV
         k2Vr4EubN7I487kRspBgVZ5gtbi44tSF8mE8M/F0kIgYjbTg9KP3seDlcoHAF1CCT59X
         lmq6Ax7Zr0dm41HgMkxVzNAIZm01Bz3nsxFt1I3CawPGqJCcH8JOUpbeuiLp2ULy471W
         X3WZEAciGpTln9N1OZJvQawRV04q6rhH93Uk7Cn27+84gJEpPfGwjnRnGSSXeXzFS+6O
         MrIg==
X-Forwarded-Encrypted: i=1; AL+hErEqkU98+hGt1T+RDlFoN+KfpGpY3IrygiqZq0NP2gMXyKE5V515KqZvF3N2LOha3A6C+Ykz7/8cf+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXFbJBfUfgaAHlARCKTW8notaJ4dNNfUdcAi6/ips2r5oLbHaZ
	pF0iL+Coqif6qle/WAx9RZFdsiMok96EPaMHKdz/n/wWny/KoLRTUYfiEOd9AiwnFA==
X-Gm-Gg: AZFdTZcl+uJCWNrqCwwTvoI5dY9ZJlkqMmPtbXtmC8gR8AEJCCv13hIfuP08FRk06pm
	4JMv+A8dZ+8ULGpoeE/bW4ltJx4R+KmZJ/wUIDYYnTUQ2pZzluqFl62kHN/3wiTPZrr90FB33Nt
	rmmHYU4EKPRhVlbp1AkGJ3KBWHVB9R8wDGJlFCCRc3LHrynAbYn4awCtoQe4n0R38C4GdhuiwQt
	9SYLUihR0/U+pBphGeb3oTmXgR4C9PDwCxAWRyfaTRe1hWpmZ43HZyugpEFPpL4fc2f8arAwWgc
	2oApdcnAQWLTGd0pmTgZcGu8hjyknZ/73YQv/6tqIzIYKgTKVWQk78YEtbGx/6hkf8UZWWkwKzZ
	jlTp7/f5EH4fbKHkxWp5ckD2/Rmu49ZMf0rDU9mcsFke5pp1PrY4wuRsQ4R/MFhwYKJdCMCSodM
	U8+/YogB34tF2LCU48PB0/rU+OsQx8HBAhauYFniYoF0QPPk8vMxweMB47fCbtjl0pYvQ/22Nu4
	MUJY8eOa97lDbnjQbYSlJE2j6ER2tYfPPHJ8bljWYKUR6n9JJfpHPKib74p5zu2/Gedla9RHYmi
	nM9xomwsnXal49db2LW8yUHTaoqbqiaDMu63+y4e+XOcebQs/Zc=
X-Received: by 2002:ac8:5f51:0:b0:560:7951:384d with SMTP id d75a77b69052e-5608f478454mr356669341cf.33.1798515759411;
        Mon, 28 Dec 2026 19:42:39 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm243056861cf.2.2026.12.28.19.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:42:38 -0800 (PST)
Date: Mon, 28 Dec 2026 22:42:36 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v13 0/5] usb: gadget: gadgetfs: fix ep0 request lifetime
 and control races
Message-ID: <0ce843b4-5fba-4656-a481-8a6e0e26afc3@rowland.harvard.edu>
References: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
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
In-Reply-To: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>

On Mon, Dec 28, 2026 at 08:32:53PM +0900, Jing Lin via B4 Relay wrote:
> This series fixes the ep0 request lifetime on unbind, setup_abort state
> races, lost completed control-OUT transfers and control-IN copy races,
> event counter underflow, and the const cast in gadgetfs_setup().
> 
> 1/5 tracks active ep0 requests with separate dev->req (data stages) and
>     dev->status_req (0-length transfers), removes dynamic ep0 request
>     buffer allocation and clean_req(), unlocks dev->lock around
>     usb_ep_set_halt() (guarding UDCs without ep0 set_halt), protects
>     dev->gadget_registered under dev->lock, and dequeues and waits (with
>     a 1-second timeout) before freeing ep0 requests in gadgetfs_unbind().

This patch is getting more and more complicated.  Not to mention that 
it's ridiculous to track 0-length ep0 requests specially just because 
some UDC drivers are deficient.

I think this entire series should be put on hold for the time being, and 
you should devote your efforts to fixing the following problems in the 
UDC drivers and the gadget core.

First, all UDC drivers should call the completion handlers for all ep0 
requests, with no exceptions.  Without this guarantee, it is completely 
impossible for gadget drivers to obey the restriction in the kerneldoc 
for usb_ep_free_request() that the request must not be queued.  (If the 
requests's length is 0 then it's not really necessary for the request to 
be complete when the completion handler runs, so long as the UDC driver 
won't try to access the request structure any more -- but it would be 
nice to wait until the transfer is complete.)

Another thing is that some UDC drivers may not implement the 
->set_halt() callback.  This is also unacceptable; all gadgets must be 
able to halt endpoints (ep0 at least). That's a requirement of the USB 
spec.

One more thing: all UDC drivers should allow ep0 requests to be 
cancelled.  This may be less feasible than the other changes, so I would 
not give it as high a priority as them.

Finally, we need to fix the race in the gadget API between queuing a 
delayed response to a SETUP packet and the SETUP being superseded by a 
newer one.  I have worked up an initial approach for how to do this, 
with implementations for dummy_hcd.c and inode.c.  Ultimately this 
approach will have to be implemented in every UDC driver and every 
gadget and function driver.  To a large extent this should be doable by 
an LLM, although the composite driver will prove more difficult -- it 
has many of the same races as gadgetfs and some others of its own, since 
it doesn't protect all of its key activities with a lock.

I will post the new approach in a separate email message (starting a new 
thread).

Once all these changes are in place, the patches in your series should 
become much simpler.

Alan Stern
