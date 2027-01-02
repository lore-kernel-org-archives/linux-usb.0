Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879421;
	b=i0soxvL+K9V+1SALKTruTNrECOBes2hM4ilCR3xkZKxIuMxzJ5Ot72Fba/qJV034t0QV
	 KXxPe2blDitWwUs22XcVprdKKDylbwBx0dq25XPMZhJnuqEsVWZaacr6DnGApqwzLs6uC
	 fDnc+48kkc2TW8LxJ3+0ay7gdTGk1wDIkAvjryAm63rQsifQKLwSJm2iy2w1U3MFAOnlG
	 MKCFzLD6jhZj/O7zPuy91KKXaNykVMjS2OB5M1He7jYuoXmYNeB1pLdD5aBuJruWcHcxq
	 V12Ws+vl7kawFkYpNlbjaaMUcxVEjAWHDlxe+sZeQrv5c2zZZdBb3RcBoUY6KCRbgZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879421;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ObAKdrk+3uikkc2uOpHN+GlNqlE1EvOL0xsJdzVHZMk=;
	b=VDwDJaLOkGDeN11/w775fW1mZ6JtJaV6rranQjwdErJ0zNgbAttOcphKuKVgZoK+F+by
	 9BjURPKQZNHR8ofLDkm6ncAvtan4KrY2Qeplj7nmGfFlvNlQ7ka7gok1HNOTB+xBb8cJF
	 vsZ5WSX5VWfAdK0ULPk7T+GgWnUJGXS9SGjkSNCosRbImMxifk7h79w2rSCGJP+5I9B81
	 jtp3Pjke9ybBYhRpJoYJYilVl1nW2UNatueNlZ38uxdEL5bxrzWyNrConUroeMiLXxCdy
	 l8pa4J5vAK4K2LcD+X25fiLFGiIZbdHFCkhZqgMDDmEiKu8sVVd1ROGdxa5eS4fgbzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNTcy7hJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DEF606A31F;
	Sat,  2 Jan 2027 08:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNTcy7hJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3F51F000CA;
	Sat,  2 Jan 2027 08:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879420;
	bh=ObAKdrk+3uikkc2uOpHN+GlNqlE1EvOL0xsJdzVHZMk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eNTcy7hJ44z3OD7hM9lRcb78/S44h6PNbgJs8mSVuksSMtIcMByAWNatrcpdyGcfn
	 ddxuoevgJvYYuINP/CthX+UaCzPpXCWX99qBHOIS1gYHA25UxGMdZKRFUfg/408hLk
	 YRnWK81nKiLF5N/upF5D5hPmv9E9Wsx1NEetLdA0n6tCC+8mz7x39WnYroIzTwky5i
	 7qvkC7Nss3auqnLeAdWYmmDaczJZ7zPtfry3MTPBFhvaS/pt9PJ6y0DfSmvTNNzD/Y
	 9CSk9U6HRJ48RD6u4sZJfkPivmio75cL4O3xFijRcK5v6ecnaQRmUoRfe4QCnQEaV5
	 T2nbvvwzesOSg==
Date: Sat, 2 Jan 2027 09:43:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, 
	linux-usb@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	balbi@kernel.org, heikki.krogerus@linux.intel.com
Subject: Re: [PATCH v19 1/3] dt-bindings: usb: add USB HS connector mux
Message-ID: <20270102-striped-denim-beetle-f3bbe9@quoll>
References: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261229032908.1239380-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229032908.1239380-2-xiaqinghuan@mail.ustc.edu.cn>

On Tue, Dec 29, 2026 at 11:29:06AM +0800, Qianhui Xu wrote:
> Describe a mux that routes a USB controller's D+/D- pair to one of two
> connectors. The reg value of each connector port (port@0 or port@1)
> is the mux state that selects it. The controller connects to port@2.

Same feedback as last time.

Best regards,
Krzysztof

