Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882251;
	b=LXMZjypggE1uqlURBt19T1k9SCw0vxX+E9Dgme2e8GRb4jFb1LljJvUuE3gBdkBH+dEC
	 Nd/Xd0F6H8G0sjGqlbUN9GIfYQnQah3olAfqrg401OQA7JGbDulYb7L6Kz7kg27+v83MK
	 cBe0jbq+bXvydCwINs5qyNW8Mo46YKqAD1sCVWvad4NyHDcUtYwNB5gKZLNNpvbN/4msr
	 c4KPz03lzj8cgSM0T8vcEqk967ywefzMHlkrii7KFF5+ixXeaiErrwKdMzzTgaG1CtG6z
	 p/CKjb5p/H0O9c0vO1/zSMbCCoLRntA0jna4J8yYp1WgwgGZt8Y+IKkxeNOCqX61pvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=C/149cAFvfCpePbiwB+xnfoPhdCSij4kq2LvUGcXTj8=;
	b=fV5Hn0T7kb0MCxkf3OlTNJhMeLFT3sY+MpTf3hLbJ3YpG0jkFFuxjB+BXSDU2PW0E2mE
	 aELmPMfabbebhmER0eNe9Cd7f4G0vFS/3f+QCwFqsdZO4XV2N1Mc3DbWXm6nqlb3Ir/IK
	 8jC73a+sBdomgpHOG0kuR3fpz8aH/ISdtPKFIrHJekeFeQkwoQPZBThcIntNEzUF8UgJg
	 lMJBdPHS5rx+kS7vY2PH21KaH0Q/R33ymDPtE79nqac6RtObEZOCE0PcFoqFTaYTpHJp+
	 1PS5Y3uFS+9GeOxjiFeqFiEU+Mw5qMT6NmYunFk+2TMiu7St2bD0W8kkHdOghGXUYpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=agqgSiCy;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D75606A333
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D75606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=agqgSiCy
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56075a8ef5cso755901cf.2
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 11:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797882250; x=1798487050; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C/149cAFvfCpePbiwB+xnfoPhdCSij4kq2LvUGcXTj8=;
        b=agqgSiCy7QfiY3mrC0GIL9yNycAD/2lwefguHqXh///8S8HQLD9o6D6+xLNTNL5ack
         oMr4CFoLkUVmq2u7KCMyPT/Tfxu7zZGC7XzamFcGaat7nMAV82j5ahxZORyOmCuGiNRq
         xMgJYLGVwntjUkExhNGClFZn+3QCMco0xF7zjp6Xq0HncJ36G2RXDA/DgQ/lkS2s5urP
         XfGiA6mGIh9P6l7G4HWh+e/eeXJMb+8Rh2lYyDO4HynMl+lK40aHka3TLoCSbCWGK+g5
         oD13hCFBkGb5vFvUsZ9b5wVarfFT/mYGWg0vwJ3KdgMtpDlfMf+upDsRfeSdotxTPn7r
         WhZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882250; x=1798487050;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/149cAFvfCpePbiwB+xnfoPhdCSij4kq2LvUGcXTj8=;
        b=jVhjAIX2xIWUAcrqk/I2A0j827gAhocz6YD/l/z98Adr5tpcR2wp0tLAGjRpKHx/+c
         0ErzLzq/eaM/z3Z7OxvSySXci5vNq22vEwrV02Ew6DaTxkVhSencc9k63S91jYoyzBgZ
         P0ZSx/2eWlkMMbjQcaNAdds9EoL8kAq9rlwvCypUJ82jVeixvZi8bKw6vTcgigNQHrYI
         nJtK0KIQwI+fI+stS3J0sng/gTX+34q/JmRO27C90dvUWqqGDcmDNoyN0nUDeG+iblIr
         y2l8R3xe8n4OtkaXPHRJqnaR/XUV5fj6MvTc6URvoHG85tqeY+kvxL/SO/cxRrwtqiGy
         PCww==
X-Forwarded-Encrypted: i=1; AL+hErHRi/FhzCBtu+ZhDVK8mW5Ir7vsMZyX6K9NRoyXFxOthmuQujviVh5Op+PP5XqWQc4+hnwaClLMTG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVRzitfYn5iWwTYFdCzW3xF/GG4/vg/EfGxDN/BJSiTOHubEvZ
	391VFqTKq398qfQTqKTFuvy5WuFuh5Zsp4bGz+F71sHZHP/rjlDo12jJdfECCuv8wg==
X-Gm-Gg: AZFdTZdp7BFNbXbf6CTLAUyarRcj579AF3Wu0N6no+BX+rRxKN4+BvlB9IvZfl9PSlv
	gHI8VbtoyFXEEGZB4X/GaH3lW8XfdRXUA/NEJru8XL4bNYDYrttdjec2x8g1BuwHVM0DPPxkwVz
	M3YOGpbKIL8cWQFT5zIFX/Bs38pNIyuiBedic2qizHNn04v4pzvckD6Sh5KfeN7WbOmR6PZmq3o
	vORV1lA9MCJjQ7ZS1+oqIbmELra8hN7omOaolfb5yVOlS/zcd7ckHuJdStaNcJ4gRRdq0TQ6rLA
	Bhc866fWSeXBJozGuRQDVxgRToAx+Dbjvu4UQWnz7Xqbj6aowaFgxuXdHGMFpZJ+M1s7IZwzzG6
	0zetaPab8YFajP9OtSACON/FgAX/77H4AOgyoKFcvl7uH0CLh5ho2muJCZLpTOR9N8stYyQGSAD
	wX44QuQY24htucBnDqNm027aH5Gz5KR4jDVNyQThoaKTL3Bfm4Bwej6njgGEktfojhn9AHMSoQi
	lc/+GyaUeujxFPbb8GAVmuOrjyj3AKXd8LPNR0cxU5DydRcw80eAiz2GVbhoi+nNb6UXIxw9IpO
	70ZfR3mI9Smvu1UToEUEwWceR+xxSOSGw+hoUzs6yMNol5NKn2Ep53AUrEIJM/goY+QZB/Yl2Zz
	yGWXWUp3Kra6bRb+0pQ==
X-Received: by 2002:ac8:5f13:0:b0:560:4203:6aba with SMTP id d75a77b69052e-5606c4942c9mr138984381cf.51.1797882249502;
        Mon, 21 Dec 2026 11:44:09 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56077113824sm50865401cf.15.2026.12.21.11.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:44:08 -0800 (PST)
Date: Mon, 21 Dec 2026 14:44:06 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 2/6] usb: gadget: gadgetfs: isolate ep0_write()
 buffer and reduce setup race
Message-ID: <b30768cc-5623-49a1-8a42-28df5f3a9b0d@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-2-a3b194680dd5@gmail.com>
 <2a014be7-e345-4eef-a15a-52f339589aa1@rowland.harvard.edu>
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
In-Reply-To: <2a014be7-e345-4eef-a15a-52f339589aa1@rowland.harvard.edu>

On Mon, Dec 21, 2026 at 02:19:41PM -0500, Alan Stern wrote:
> On Sat, Dec 12, 2026 at 11:41:16PM +0900, Jing Lin via B4 Relay wrote:

> > @@ -1299,27 +1300,55 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
> >  
> >  		len = min_t(size_t, len, dev->setup_wLength);
> >  		if (dev->setup_in) {
> > -			retval = setup_req (dev->gadget->ep0, dev->req, len);
> > -			if (retval == 0) {
> > -				dev->state = STATE_DEV_CONNECTED;
> > -				++dev->udc_usage;
> > -				spin_unlock_irq (&dev->lock);
> > -				if (copy_from_user (dev->req->buf, buf, len))
> > -					retval = -EFAULT;
> > +			unsigned int	generation = dev->setup_generation;
> > +			void		*kbuf = NULL;
> > +
> > +			if (len > 0) {
> > +				spin_unlock_irq(&dev->lock);
> > +				kbuf = memdup_user(buf, len);
> >  				spin_lock_irq(&dev->lock);
> > -				--dev->udc_usage;
> 
> You should keep the increment and decrement of dev->udc_usage around 
> this memdup_user() call, just like the code does for the copy_to_user() 
> call in ep0_read().

Forget this comment; I made a mistake.  dev->udc_usage matters only for 
unlocked calls to a UDC function, not for copying to/from userspace.

> Also, I don't really see any benefit to clearing dev->setup_abort here.  
> That flag means a new setup packet has arrived since the user program 
> read the one it's responding to, and this fact remains true even after 
> the -EIDRM code is returned.  (Of course, the same reasoning applies to 
> the code at the start of this function, and the two places should behave 
> the same way.)  In the end, the only difference it makes is whether we 
> return -EIDRM or -ESRCH if the user tries writing to ep0 again before 
> reading the next setup packet, so it's not a big deal.

I see that patch 3/6 uses setup_abort in a more substantial way, so 
never mind this comment also.

Alan Stern
