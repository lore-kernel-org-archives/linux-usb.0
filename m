Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555221;
	b=0pDT39C13zc/CEFoa0+FhxWj3tzSF8FlGZagqZQYUSS46jS0u9AL3UATwmSBc2zGaliE
	 9NxE/ttqpQ6cRvYZMCHmlgw0KiQtrcrYC2MLCPxhLXy6R1AcQPk3+UccvkWtWFqlYwcSr
	 ENKD+yY2DSvd5S7FljM1KVlTlcPrkMVbbqLgveLHsKMDsPp5btOp5wtIOD0e1SMfgx3On
	 A2VOhwLtQBRerBBWwv3nQM2XWsIuLPhlH4+05xqgl1/p5Tq3T4eNqCPFCUFpUZOkIngWb
	 5VTCIktfNR0SNMjvqupjkW3CbuJUNn73XMDaJkYyUA7STq7MJau5DKIKAmdegwh1+qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555221;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BNmgnVBGF+lxDES39+7d4OKkFTlC+96no74mhGhDOG0=;
	b=BOL/cahiveFyI9PADpm7ZrBxyk4RgucHsSMZcQrODei5TlmqN+XQKtJ4TvAGJxSw7073
	 xROZ9vbmSaUUUY5AmtS6rRtaFCR2036OQILfj5FR8I7oqyXU8gs3ZGeX8pCjTwt+Rsnww
	 vimf0GYxSs1Jnhbrn8PJmc3vZZCKjvPuVK89FvYmIWyi/SXa1rzEC56dYRSlC9g9RPeiC
	 422rArq0tEhzre4nL6Tt9QPVMoPiXDx19uuqPWcL2snb99hVLtO8P0K5tWZaCRKWEyFel
	 UjewmD4a/9Jz4mpUua5MROK8ap34ouq4VoGqH9ozQ7Ydy9itzuboZrpKmPHyP+G3hkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gjj9m3cB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0599A606A31D;
	Fri, 18 Dec 2026 00:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gjj9m3cB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529D91F000D9;
	Fri, 18 Dec 2026 00:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555220;
	bh=BNmgnVBGF+lxDES39+7d4OKkFTlC+96no74mhGhDOG0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Gjj9m3cBtPxCrmTlGOsTLe24D0dZgB9cD6woLNrJu3ZEa7ir41ZLIvP3P61LTvu2u
	 z0pbS9pwwMqD20nsDo/17Q4eOueey6fQYQhD+Pcrs7N1CcANus6bL6JxT9uaS4dcCl
	 Cj4lhczCmRmE3HRHK4Y++3sZkRRxOUYhKyV8+AvgRHmqhYppwPFDqW3rxTSXYl8jjD
	 V1vsN8Wf+/itisw5MnoI+jxTEyNXWh5ilD8J9k7PfZ3DeQ2DTlRlIXnBWD+1o+D7pb
	 5ECGJ3QiARG5IG7FtQik2X3CWM6WFhEyI99w1P3DOk2rGXKJSZubj2g2Vye7PDMvgj
	 r1rDfCmp2oN0g==
Date: Thu, 17 Dec 2026 16:53:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, linux-usb@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] net: hso: cap the MTU and drop oversized frames
Message-ID: <20261217165339.398c6254@kernel.org>
In-Reply-To: <20261120012309.19-1-chenaibing@cmss.chinamobile.com>
References: <20261116014904.556-1-chenaibing@cmss.chinamobile.com>
	<20261120012309.19-1-chenaibing@cmss.chinamobile.com>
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

On Fri, 20 Nov 2026 09:23:09 +0800 Aibing Chen wrote:
> hso_net_start_xmit() copies skb->len bytes into odev->mux_bulk_tx_buf,
> which is a fixed MUX_BULK_TX_BUF_SIZE (2048) allocation made by
> hso_create_net_device(), and passes the same length to
> usb_fill_bulk_urb().  Nothing bounds skb->len today: the net device does
> not set max_mtu, and even with max_mtu set the core does not clamp the
> length of the frames handed to ndo_start_xmit(), so AF_PACKET with
> PACKET_VNET_HDR, tpacket_snd() with a vnet header and an IPv4 route MTU
> metric above the device MTU can all deliver larger skbs.
> 
> Cap the MTU at the buffer size and drop oversized frames in
> hso_net_start_xmit() instead of copying them past the end of the buffer.

Applied, thanks!
