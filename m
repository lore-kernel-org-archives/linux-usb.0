Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257477;
	b=YdNbFXm2boa1zH53vb+hytHx50r8YbrGv9ODb+dmC9KGrBINB4e3Bd1ncO5HujJjIsa6
	 wfQSwWEck1bYpEmGZKYHWQWWcw3T1MKhdu4zcHA1200et+N1AYvdxoxYwZHzO0IucRBnh
	 cBZuLra07MaJI9yKBiCmeBhtivC00v/C4gsnGPy/CxLST4LGgVPEUenHqDZIPf5lwOtJB
	 HdnwdtAIrTU9yxuXau1b/oONsrU2jm6gF5WHJlg68WqlBaGfUTiDa7tL3YOFLv7mLGWhe
	 AHXfP+mAEGf2H7HoF73cd4X+eZcatB8uvL3CC2i9OrxP+mXtdrfVj3+JCggG+DQO7wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257477;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Hy4JY4w01wDrOCMDGScjjp3k97Lzf/lHZr89WOOTpyE=;
	b=yfkaJGF04XPTJjkg/8iHICWyr80D3dBv0sGbfWEMtwGVauYKiJ0mak920y822KknaCLV
	 oimPZMyVJsv8/9pe98+wTrB+2jrfSlwkrzjKmrY99lWu7wgvgMgISzXMGP0kal5cV6VHj
	 vGa6j74pgTkFBGJqFGbHvce42YKdT0nYlI3BBEowU4kZ0khH4AdlJTmAtDk/1aZLys9YA
	 SQSG21wJdPHDsNt5eDsjiN995QR02js5XIC9gpC3MojnbIZwMduoCS02SX8CcvF6kqBDV
	 any1k2vOAt1SOr7O8Wk0zLjQ2FKwnbs3MV0V1nYwYj8wuVmZo0MOpH7uDnkf6uUrucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eUAfZk/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06EE606A31D;
	Mon, 14 Dec 2026 14:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eUAfZk/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C2971F01563;
	Mon, 14 Dec 2026 14:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797257476;
	bh=Hy4JY4w01wDrOCMDGScjjp3k97Lzf/lHZr89WOOTpyE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eUAfZk/b9m63iIhCGTts3ELz4RuizSzyNRyKJMvd+mLCNEjuYzOH0RmB6AIFnJchQ
	 LcsMPMdM1yBfmtcYtk7+Bbjbp6oYtR+rgk604LtuFttcYChJvlCYYnyeALBIaApi/f
	 yUO8LqYcgVDJz8Idob6nkkNuEkYEC7jX2/8gIaTk=
Date: Mon, 14 Dec 2026 14:59:19 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Liu Junyuan <2058432396@qq.com>
Cc: nkapron@google.com, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] usb: gadget: udc: handle NULL request in tracepoint
Message-ID: <2026121417-playing-conch-c3d0@gregkh>
References: <tencent_5CE7CA90D93A0802C13607BDEE21F4D4EF05@qq.com>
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
In-Reply-To: <tencent_5CE7CA90D93A0802C13607BDEE21F4D4EF05@qq.com>

On Mon, Dec 14, 2026 at 06:47:51PM +0800, Liu Junyuan wrote:
> usb_ep_alloc_request() passes a NULL request to
> trace_usb_ep_alloc_request() when ep->ops->alloc_request() fails.
> The udc_log_req tracepoint assumes req is non-NULL and dereferences
> req->length, causing a NULL pointer dereference.
> 
> In the syzbot reproducer, raw_gadget binds to dummy_hcd. The dummy UDC's
> dummy_alloc_request() returns NULL when its kzalloc_obj() allocation
> fails, including under fault injection.

So this is only a fault-injection issue?

> Make the tracepoint handle req == NULL so allocation failures can still
> be recorded safely.

Why not just bail out when we can't get memory so that this never
happens?  You are affecting the fast-path for something that can not
happen in real-life, or if it does, it should be addressed earlier than
the tracepoint.

thanks,

greg k-h
