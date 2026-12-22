Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976420;
	b=xPvBxju3hMCSY4vo+0pv0VDaqkxP4ww6gni/Kagbs+u1tlGVQiSZcn0BN446aJ4UTCBm
	 BkXNUok1K9YpK7KFBi65DixwCbjmuQCeIb1sUOorgtGdWyDnC8Qu9QqJiK6wRHBI80u08
	 HHKs72uCAhogZQXp10UFNpcou6SnsTU2XyZR+oTMbQ2KJyeLN+v58nHrVUnDIaor4v7Dc
	 mQfBZyZMI5ZTey07O+4BiEe9T87XBGf8CVFmvfeNVdr9IUeZ0tt3xcYEZPnSfe7V43W/6
	 ZIOGgo5GiW0Fn6ZG3SW4kae/LdDVE4QJF1rnNzuCGZBIbxv5NI5iPHBVhOxS0PB9QfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976420;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jlpY1yx9E/Kx496Rt7a8qQifbb95clUgtS34Txt6ZTI=;
	b=JZG3zghqWx9TVw9jjLBuuoJ9/iNbqQ/Dbfw36mFCqVFoVYOrMqIX9srZiz+AWsKea2OA
	 yUR9A6SPd/YoLor8SBC7Ci1AJPclljMS95Kuqrigl7nSlvX7TGXax/4SbSad48nniMg+5
	 ZlxXIkByxWjWRIxwLZWiUrNiszmOyJsjojA4WI8LP8p2vf9/rX1cVuXQj6MuIZupbQPMA
	 ezfx3QR/4kxW1EgZNt4cUOXUt5nKxbkaHMKEr1rUD6OKf1ynKdLeweugN1N3wwF2hworM
	 S3a2pLUT6sy0umhNvKmGcQJ6nHm0kkpaXfCZz+6IFlQeq8DK86sw+Rm7neVSd6p1Pkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1IGODViZ;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A774F606A31A;
	Tue, 22 Dec 2026 21:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A774F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1IGODViZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=jlpY1yx9E/Kx496Rt7a8qQifbb95clUgtS34Txt6ZTI=; b=1IGODViZcx22ehOgnTwTPi2A+w
	y2iq30WxskvRtsMRzVzJ91jj2T8zgbU2GHMvhdW4gYrepnsA04Egp+lUCssVE9g/JgzueMrFnUrxe
	N0fRsewqxco/p/5Wm2maVpDJKVFsl5StZcYZdK/S28ZE88Cnjv70N8jXorblaKU2vq+s=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xg7nY-006di2-Nt; Tue, 22 Dec 2026 22:53:32 +0100
Date: Tue, 22 Dec 2026 22:53:32 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Ingo Reitz <ir@9lo.re>
Cc: "oliver@neukum.org" <oliver@neukum.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>
Subject: Re: [PATCH] net: usb: cdc_ether: receive frames after a MAC address
 change
Message-ID: <6232bbe4-2a9f-4aaf-90ef-a19f18e9c09b@lunn.ch>
References: <9Vog-gFoiyCRb-6dbxUABthcv6ntBDtKDcSCOd2RQ0moU1pPysK6rgyTZKWrSIWD-i6VAhYGbJJeR6RsOrbhq7KTe3QJ2K-TCp9jF5wTXI4=@9lo.re>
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
In-Reply-To: <9Vog-gFoiyCRb-6dbxUABthcv6ntBDtKDcSCOd2RQ0moU1pPysK6rgyTZKWrSIWD-i6VAhYGbJJeR6RsOrbhq7KTe3QJ2K-TCp9jF5wTXI4=@9lo.re>

On Tue, Dec 22, 2026 at 05:30:12PM +0000, Ingo Reitz wrote:
> cdc_ether and cdc_ncm use eth_mac_addr() to change the MAC address, which
> only updates the netdev. The device is not told, so its directed packet
> filter keeps matching the permanent address and it drops unicast frames
> sent to the new one. The link is up and transmit works, but DHCP fails
> when the server replies with unicast.
> 
> This was seen with an ASIX AX88179B (0b95:1790) bound to cdc_ncm on an
> arm64 system, using a MAC address different from the permanent one.
> Setting the interface to promiscuous mode by hand made it work.
> 
> Request promiscuous mode from the device in usbnet_cdc_update_filter()
> while a user-set address differs from the permanent one.

This feels like the wrong fix to me. If you cannot change the hardware
filter, you probably should return EOPNOTSUPP to the request to change
the MAC address.

    Andrew
