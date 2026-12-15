Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345701;
	b=Cj3+Q60soyKLfL4BAMYNeEEEEJw8QodxaLrgD31pOt9W0YzhbdaWWNZwJWhismmNpI5p
	 IotHqlRvhNzEcXqyiAj1KvNVF0RvUrFabFf4LFkmcc9Efa2U94URNC7ECfRPB0MBw8F4q
	 /l/9CoXDe1GwtsBMO96CHtZaEOro2o34Tfba1n0MojziRiUF0mrftAlWX8iYbtvK0VPXO
	 75SZFOD2wVDvKpECkACB5p9d67169iqmJMA6pJk/AmX5vafLjSoj/SIfEhRRCfQhpPi6W
	 gPiyP/gUgqLH9HOvMey/y2uHy+ZmUBqPwPhOwVH2FQ5s/mMRwk+igoGUKxjIU9/fj8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345701;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oWDKieOED554e4W8VUV+NZnfLzW8Z+wbtChi4yr3xo4=;
	b=P2sNc4zs4DqEh5qcagVKOS3U1juB7DBc1yYJ/HdKR8VkoYU0VQBf3gl3XDKljfNhk0Ko
	 mBErdN4d1ordlQf7OzYUIWwsFX+sW4raf6frNbYmSSRsclXO4EWfC5uDZKFPHToxJTBat
	 +K42m22IBoRAmizhoVqu9+4p1KqPZPeMooa2ubPL3el92MayEwY0RekIBRE5LQ0LN2E9e
	 SZNFbCLjkDq6Xk5OOy/7xbVmFvazyLgkSYQujBjDm9mg7jbhojtE47zXqC4HHI8jgV9I2
	 PjmACCCzz0io6v9nAa16w5BBTYWJn0G3jGIEu1mQaZeIRkf4liWQL7BTRvuAJfh7mmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w1Y4nY4t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C50F606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w1Y4nY4t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91EA01F00936;
	Tue, 15 Dec 2026 14:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797345701;
	bh=oWDKieOED554e4W8VUV+NZnfLzW8Z+wbtChi4yr3xo4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=w1Y4nY4tUm5HfDjiznAUVvfBvsZFhknsqW1gqvy/dnqwlnZGEYenqCY193BvJ8KQj
	 0AbymW76rf32xrDtwJAVLq5CaFwtuzk/KSYMT4EV3qGdWnppCSOnSQiRl5eT//TuPO
	 a+oLq59729pGtrIPAkKVktnaP9O8QOXD3CpdFwEk=
Date: Tue, 15 Dec 2026 15:28:51 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: "kartikey406@gmail.com" <kartikey406@gmail.com>,
	Neill Kapron <nkapron@google.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: don't take su_mutex in color matching
 show
Message-ID: <2026121543-deputize-appendix-49cc@gregkh>
References: <20261215050653.14315-1-kartikey406@gmail.com>
 <20261215140443.34675-1-tkdkei@outlook.jp>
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
In-Reply-To: <20261215140443.34675-1-tkdkei@outlook.jp>

On Tue, Dec 15, 2026 at 02:04:46PM +0000, Keisuke Tsukuda wrote:
> Hi Deepanshu,
> 
> This looks covered by commit a3f3e1390f47 ("usb: gadget: uvc: remove
> su_mutex from configfs _show/_store callbacks"), which is already in
> usb-testing. It removes su_mutex from all UVC configfs show/store
> callbacks, including this one, and protects color_match->refcnt with
> opts->lock.
> 
> The syzbot report cited in that commit shows the same frag_sem/su_mutex
> lockdep cycle; only the show callback differs. That report reaches
> uvcg_extension_ba_source_id_show(), while this one reaches
> uvcg_color_matching_b_transfer_characteristics_show().
> 
> Could you check whether this report still reproduces on usb-testing?

there is no context here at all :(
