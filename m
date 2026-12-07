Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646717;
	b=36VVKy2RBb/yxTH7YlUxN1EmLdtxQa0U20WfpaJlIxuFRsT0/03UypqeefQFA//j/3OX
	 UDrn3q/dyYNQo24nFPQuGhxrj4vS9z3LPr4ewXlp+EpJzI2cPyNXVFPBEOZWjzPFUT6+w
	 76vZugc7Zq6bqfs3diXmIjj3yfLNy0YGou2iU4O4BJBzX9mb6+QrC+YIv75EKeJAdxCC1
	 BZUCXsvPQb6lzDarc2MA/LQ/xYRve6C5lvAFYqBOHCEfsrbEwOljFJYIlk98R/aX+96KI
	 9n9J8jB6Nd5AL9vUzT+b0NXijTYT4nJnJYly4b5LBg3aXs+b5Lc0dlxiuiRO5lFq9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646717;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hmv0RCIDvW47vsnWNM6BU7bvF5Ztp1gO2exIOh4FNZ8=;
	b=LN5lUPs7gRsNFGmbbpWQ6J1hZaiaRM32ulbNUzp+6tCTvfkvQ/HUNl+Wq4lyseVhAt6d
	 a3wOcsadqfYnbhMuzMRH0Tl8AwIZocNCP/cF1yiLYwmqjG+BQ0X14VWtloqXFr5Z9awY5
	 5g+x/Nh5RME7x9v9powIEYdpfnO+7aSxFGO3BlaBKIcT6lz8goiWnlo/udfKYR0WJ4u0w
	 bf6iqH/DoJ0kDfSltF0EGBBOmMG0F4kBrSthaVBq0fitItyKXrshoJndJFeARsiO7wlbG
	 qfQ+0DdfFbc/Yu3wMDRoY3URnGGcwKx5ZK2P9Er6NsGFQe08HJ/I7VEhO8tUAVM5dVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oRKBWh9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99B1606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 12:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oRKBWh9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3761F00A07;
	Mon,  7 Dec 2026 12:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796646716;
	bh=hmv0RCIDvW47vsnWNM6BU7bvF5Ztp1gO2exIOh4FNZ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oRKBWh9V6FnY5IuBLUpumLnLMmpOWANCLnRZO2s85vh8gRiKdTEvV6qRtpotBh1R9
	 W/YZZBXbDKljHqVr/XGJmLRB7qs6mVtpQ5jpnlyGg+i8VwfZbWpmJuR0zHAFJEX+lc
	 di/jnm50P/9gWF21N/4vjiH3vh6hotRdOXjdHgRM=
Date: Mon, 7 Dec 2026 21:31:54 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ibrahim Zain <zeroxjacks@gmail.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_printer: close the soft reset races
 with the data paths
Message-ID: <2026120728-hatless-daily-c203@gregkh>
References: <179663633779.1169.4044301468421337171@gmail.com>
 <179664282351.999.17952148785051709278@gmail.com>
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
In-Reply-To: <179664282351.999.17952148785051709278@gmail.com>

On Mon, Dec 07, 2026 at 01:27:03PM +0200, Ibrahim Zain wrote:
> usb: gadget: f_printer: close the soft reset races with the data paths
> 
> printer_soft_reset() rewires the request lists and re-arms the endpoints from
> the control request context, while printer_write(), printer_read(),
> printer_fsync(), rx_complete() and tx_complete() work on the same requests from
> the file operations and from completion context. Nothing serialised the two,
> and the reset moved requests that were still in flight.
> 
> Two windows followed from that.

This is obviously LLM generated text, that makes no sense at all.
Delete this whole changelog and write it from scratch in your own words
please.

thanks,

greg k-h
