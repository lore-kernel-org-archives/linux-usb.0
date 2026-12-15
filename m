Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357337;
	b=hV9EMXH1Rsd+0s1HK+MrF8M7Xh4jY6v4QVfu3dDq8SYDSFPhOzOGSxm6lVdXjKXAbgO0
	 Iyp6A7G/85zWZyWNdErDBLCqIihBZVg6qpQ1wRASwJMgIX9gH7qtkrlfEJ9k8tqPcANjJ
	 eCmPYcOMTGjQKfdkjfWZo/gpNiPUcI4uzxVhyXPsLy7T84nSsl2KZg3mX+tevVTlJExVN
	 hytnET6810TNngZrKwt4K7jMhL7ql2yQ4MO6NnlhWI2IyADbiv2USdVUK1WsXaeRgZvGq
	 ypaKire+uM62wDyvZwCZsH9m09h7P3651TEzdH7U29nYC0ie0LBCwgrMjTUzT5jVJEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357337;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aLaqtzZ+g2SsZqAbXp3wupYiVcRzjPtnriBy/cZ5K/0=;
	b=L2TZ/qpkXdUf0C2je2iZ3NO9ysvbYaagMdnnp+mDst96GiNFhmSqSL1huB6G8dZfaTKu
	 iKMyNvALNFxwf4gT4qXN/I7a/+WuD733eyQQ2408EA7s5jC/E5EAZ4froMINtdbwuiDIg
	 Ssqh1T7vDeZQxvVkfOFkUR/38iZfmZ/DS4ZgeWlbEY0wTsRq0rc6opNGyax0TrnpF1k5h
	 aIAIkrHF5V/X3e2L46lDQL3YPlBCAtZWhZcTxDT/TR5QGygePjbSUYqFiZsglFbrsi8hw
	 neQ4OH06a6qTpzF3ctXxSmguQRZ/UX5Tw8ge7VNoNMPxrZrzSjaPC1/QMFgyy245lyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBRjH9Xw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F95E606A31D;
	Tue, 15 Dec 2026 17:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBRjH9Xw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94F8A1F00936;
	Tue, 15 Dec 2026 17:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357336;
	bh=aLaqtzZ+g2SsZqAbXp3wupYiVcRzjPtnriBy/cZ5K/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZBRjH9Xw6ZcpMXOefdWtRQoJKxHAkUv6RtL/iBAbRSwtFUpimmO1oHmnp4lxzdg1g
	 ddpNL12Bv/asaVR3KWVF+Nu9pdsz3jTkonJSGrLIA8L8eK9Ni8NIAE0HtYyit8WGR4
	 5n71tOmpuNs0NLw2ur6lPHTT0ZT6NZL8oW4pyE6oeJbywnIa4Id9FZnoGBuz7OHYpr
	 cc/YqpgmeKnOggcA7jbXtzhNYG4p5cyMKT+gn16NuHuIQJm2V13mANTj3cyPFJT5Wx
	 wcapDyj4mCVtDWx2W+yOpWc05ZGvmEbTR2GN6v3PTHZZQkEsJWWQSYdnZXL4z9vxr1
	 Q21v1Q6PD+7sg==
Date: Tue, 15 Dec 2026 11:55:35 -0600
From: Rob Herring <robh@kernel.org>
To: Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Anand Moon <linux.amoon@gmail.com>,
	Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: usb: vialab,vl817: Use usb-hub.yaml
Message-ID: <20261215175535.GA2739550-robh@kernel.org>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
 <20261203-h64-usb-fault-leds-v1-1-8d2ff6b6c742@iav.lv>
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
In-Reply-To: <20261203-h64-usb-fault-leds-v1-1-8d2ff6b6c742@iav.lv>

On Thu, Dec 03, 2026 at 08:50:59PM +0000, Igor Velkov wrote:
> Reference usb-hub.yaml instead of usb-device.yaml, so that a board can
> describe the downstream ports of the hub and the devices wired to them.
> Drop the peer-hub definition, which usb-hub.yaml already provides.
> Limit the port numbers to the four downstream ports.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  .../devicetree/bindings/usb/vialab,vl817.yaml       | 21 +++++++++++++++------
>  1 file changed, 15 insertions(+), 6 deletions(-)

There's a similar patch already applied.

Rob
