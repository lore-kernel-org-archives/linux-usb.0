Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354716;
	b=HjmW+PGMU8VTEP/8Jpa114IPAWX2mTsROTuGdYyxOPG+rqhHgbyOo2sQyO1KHg3pQW5w
	 bAs+0hkYgS4UyTQe2d8bjTJYBXlJ0s2nMeyOE+L4BUNVIOVn4jTYxJ8uL22x9xPzcq0iE
	 79nA7SjaK1mX+dvF23XSGmVkvDpNCW6IXpQNNlUFQs6++cTPQaB7+AQRoA76rOMiWILtR
	 1DFXYQGibtyTSSfw1cmcDflgQWwwIf5A6RKOWUopA1XQKFHz/ApC6pYH3iCPVy1vAvVmL
	 YecgaF/O3qLejVqKLso5bVebO7o9z1W8qFpDJ1/Da5Gm8XX/7ebRhOAMjpKaLWwTELw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354716;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wGgKxAnRuKi9hTHSTyUBUj3Vn/2Nelco+Ls9dBA4ons=;
	b=RI+QiGNFS6ASn6etr6GXyW9vTcxbhPjja6P7EE+z/zpEksAGskvBzErSmBaFHADy2T6O
	 By6euW97FPWDOswLmwV8ssTSeF8RxMLwkkQTsfaTEVrPsAqds+Nn9ugVW/J7GsN0Q022E
	 zR/pumFdHaKC+eYPiovGGJt3sk6x5t0rROakWVuNrrbBZug+BSrcGQLPf0uJyasH+Srpp
	 AdFVioi6e+DjciY1J8awg5Ka+/rBGHcJ3XeeUkIJXXZdOX6Gu+otpGLPcCZELktL0IDXw
	 kRNAzjWiy0Q3D+dXyV2ZceUGC3UsnPOXHo/46AGfPkgfwMbdNndVVaM208veN42DWaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R2hSxsTi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D0B606A330;
	Fri,  4 Dec 2026 03:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R2hSxsTi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C6E81F000C2;
	Fri,  4 Dec 2026 03:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354715;
	bh=wGgKxAnRuKi9hTHSTyUBUj3Vn/2Nelco+Ls9dBA4ons=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R2hSxsTi7jpKTjlMIpIjIdSKQTe60aZ6FqA19L+0q/5hagOF99ZAgZ+n5Wozs2q/7
	 tofJarTVFTCA9xzcUUO3iAUyM+DPmIWy6vfg2xnkCv/UiCkvxjYgNAqX3kkgDx8/Bv
	 c6Wk9OWxWkppeWDbLWU2BbIas5MI3nLxkofUDNvg=
Date: Thu, 3 Dec 2026 20:08:12 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: hanzhijian1991@gmail.com
Cc: andreyknvl@gmail.com, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+d83b3c49738aea97c0e5@syzkaller.appspotmail.com
Subject: Re: [PATCH v4] usb: gadget: raw_gadget: fix ep0 request leak on
 unbind
Message-ID: <2026120352-dimmed-coat-6660@gregkh>
References: <20261124012837.2071714-1-hanzhijian1991@gmail.com>
 <CA+fCnZc1qd7hpgp1sN00CHw3JzhkhBCtHMjQhw_OKbzfVMeEOw@mail.gmail.com>
 <20261201173001.3141592-1-hanzhijian1991@gmail.com>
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
In-Reply-To: <20261201173001.3141592-1-hanzhijian1991@gmail.com>

On Wed, Dec 02, 2026 at 07:03:02AM +0800, hanzhijian1991@gmail.com wrote:
> From: Zhijian Han <hanzhijian1991@gmail.com>
> 
> You're right, thanks. I re-checked the syzbot console log: it never
> prints "failed to queue connect event", so the reproducer does not hit
> the raw_queue_event() failure path my previous patch targeted. That
> path is also effectively unreachable: USB_RAW_EVENT_CONNECT is the
> first event ever queued for a freshly bound device, so
> raw_event_queue_add() can only fail there under OOM.

What is this in the changelog for?

Delete this whole thing and write it on your own, no LLM at all.

thanks,

greg k-h
