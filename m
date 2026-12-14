Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285320;
	b=jb+ya5bjrArHhxxoV6ty8CzfeWLHCgWxr3KgaxLcqZGnky6StcsKEaKVwNDwWQyLTY48
	 D9S0B252zbd9CmV8u+67bKuQf7H1tAD6k6qAYnuB6m6UFsR/CqAfaBgw7UQ27tGAo84g8
	 NEg/jRBqqgA3Hpm/g2rA3RyahsVsvxh+0bEje/I97xfH/fqzJ3EXoWq78ll/bhjyb31KH
	 TXYNszHjEQwPwcHplNXpMb/xjvCPbC93M0v5CysAPTQU+dkiAPNlyyt1UmRs7Nmc/fB7+
	 VDKf856wdkpVC1Af2olT3x00SL1FPWVNcIPjbyCz8NA+qMF+FPEE981zdIINWhF+pew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285320;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6dIiPu3ihx4KWr+wLqt0ybh/5RV4ccRihEI/E/FNtNg=;
	b=wUgiX96A5HFoOS+QOuWVdvNNoh4+ox1jQApPmpYZKTbNdIyqKkCTaggORQZrZBil7T3Q
	 uL5hr9DlWrY1AURCmdtG94lm/g2/eMgjhyn6QOIYFPCPUsxRKC1N1FTXIQnSbU67pINML
	 Y+tp6/Ls568l05Fbnw1nfr7DRarhU3ISmhri+/zLCA9UbfkVsR8Dnvuvolq5B9yveRa9/
	 yssfmHXrknHznY/1/JHFwWC0Ac1V5yKz+g72qAZJmgSp2PxhaEZWgS8bLUeg8oQO5yeDs
	 pjWTsqFxlRRqxPW3Nf+0Vg/uA0h+P6sucN6PTLHKaHH0AeoNspcsjTxZ/3R3qUORZaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ypyn5H4V;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CAD606A31D;
	Mon, 14 Dec 2026 21:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ypyn5H4V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=6dIiPu3ihx4KWr+wLqt0ybh/5RV4ccRihEI/E/FNtNg=; b=ypyn5H4VyxpYP65h8TI73vN0lg
	Kz3NYn05o3hKmkuvE9cByHtn7AIhotbFyKfrVZm2rHuzhf+W5ikmzb+2ocNzBPAArF2f/8XyCUfW5
	czaZWU2W6bvcjwLxvxB7HM3I/UG9KLr7u6GT59fo4XzHynrPcV9JyOftikiBpVgB+qZ0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdE0i-005ALr-7Q; Mon, 14 Dec 2026 22:55:08 +0100
Date: Mon, 14 Dec 2026 22:55:08 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Zizhen Liu <pointerliu@126.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-usb@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: usb: sr9800: reject endpoints with maxpacket <=
 1 to avoid divide-by-zero
Message-ID: <aa1c5311-fbc1-48db-a7f1-8467f05e06ea@lunn.ch>
References: <20261212140547.1554861-1-pointerliu@126.com>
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
In-Reply-To: <20261212140547.1554861-1-pointerliu@126.com>

On Sat, Dec 12, 2026 at 10:05:47PM +0800, Zizhen Liu wrote:
> sr9800 requires the bulk OUT endpoint maximum packet size to be at least
> 2 bytes because sr_tx_fixup() computes padding modulo (dev->maxpacket - 1).
> 
> Currently, usbnet_probe() only rejects bulk endpoints with maxpacket == 0,
> and sr9800_bind() performs no lower-bound check on the bulk OUT endpoint
> packet size. A malformed or emulated USB device advertising
> wMaxPacketSize == 1 passes probe and triggers a divide-by-zero error
> (#DE) in sr_tx_fixup() on the first transmitted frame.
> 
> Reject bulk OUT endpoints with usb_maxpacket() <= 1 with -ENODEV in
> sr9800_bind(), and add a defensive guard in sr_tx_fixup().

Why add a defensive guard? Defensive guards just mean you have not
understood the code fully. You should be confident your fix is correct
and this cannot happen. Or don't submit the fix. Leave it to somebody
else who does understand the code.

Now take a step back. What is actually sensible here, for real
hardware?  We are talking Ethernet frames. How about an Ethernet
header and checksum? Or maybe you want to put some actual data in the
Ethernet frame?  Maybe consider that 802.3 defines a runt packet?
Would that be sensible? Or maybe look at the USB standard. What is the
smallest valid packet sizes?

    Andrew

---
pw-bot: cr
