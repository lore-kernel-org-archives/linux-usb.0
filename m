Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888496;
	b=RwSJcvQgzH1ZJUxRDV1fBhhoAPUF/Z47rPzLrp/VD2+K4W5Wp2vv9691TEd/pdyCTDCx
	 Ht54ozoGfbO5aQFguwGM06foFLDL0n4lbyguBuKBOupYm3kC9Vvrw8RgLdbRHhPBA+9/M
	 A98I2IVc22UHeUdv0MXAa92kCj8Z/drYst7On44WcReWCHMdG/BRp9YPPRy/beeJAOYnk
	 TvkLFA7AQhmhfHjQ3wOmvxv8Vd51tx/h6LHxRGTqtc5AASLur3wyUO1ZM1HWQfrCN8xlY
	 09URZCmU1snBS6BcmiIBBkTttaAOj3qw5N+QVx2AAp513cipkq/7jqXM4ojQVKd3eDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888496;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=fLlo/aNZEWl7y7pylaVW6Sq5imaS8fHOzG3BbRJc1yk=;
	b=3jJ58Gtz6rQ331m9q0R8eB9EqC9vFF9G4MTkjopp2tT9heSQUknJFBNPnRHQWfHeVF80
	 4Pv9pCpcf9iZEpVG88nrshTloRvdX/qMcjwYWfRy4UHwmyDUHcSvxm6sNH3jpPrUqq3un
	 UFz9gw/Q8rTl6FiVxTfkWrZek4XKR5+Pax4yOUUNt8mzaM7EaGafrcr8LKzD73pfKuhkn
	 uL+AmpkoqQBHD6a6QmLeOpvQYI26432mKC7yuf8rk4tpEwuq4rzwyVmelvCtt3KCdq9cG
	 OKntVkdmvcEQRkGknYj3MPccOBooQOKmcRn9WS5JA+SGPRvZWz4jDlaybE7KZCcrYSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=pnOMsCRy;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A047606A31C;
	Sat, 28 Nov 2026 17:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A047606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=pnOMsCRy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=fLlo/aNZEWl7y7pylaVW6Sq5imaS8fHOzG3BbRJc1yk=; b=pnOMsCRyXASXetv606kSZTVuDK
	hc/q749F1W3EDd30ET+2Q7hkzWnMQfWP1xJnG3U2X4+4vueU4wIkT2mi4ZyX0MXDWbIUhA8nJ/VrF
	KWza+tgHPWOpJSHaizoRS9JT+EQSc+h5OYH47Nz0+iT9VX0GMh2P96MKpu+BIm3a23xM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXMdM-00215z-Om; Sat, 28 Nov 2026 18:54:48 +0100
Date: Sat, 28 Nov 2026 18:54:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Birger Koblitz <mail@birger-koblitz.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-usb@vger.kernel.org,
	Benjamin Larsson <benjamin.larsson@genexis.eu>
Subject: Re: [PATCH net-next 1/2] net: usb: ax88179: Make receiving FCS on
 AX88179A configurable
Message-ID: <974f65ed-3738-4a79-a35b-3e19532dd055@lunn.ch>
References: <20261127-fcs-v1-0-0c4ede015bf5@birger-koblitz.de>
 <20261127-fcs-v1-1-0c4ede015bf5@birger-koblitz.de>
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
In-Reply-To: <20261127-fcs-v1-1-0c4ede015bf5@birger-koblitz.de>

On Fri, Nov 27, 2026 at 07:36:26AM +0100, Birger Koblitz wrote:
> Make reception of FCS on AX88179A configuration-dependent.
> 
> In contrast to what the name suggests, AX_RX_CTL_DROPCRCERR
> actually instructs the MAC to leave the FCS attached to the end of the
> Ethernet frame when sent by the USB-adapter to the host.

Do you have any idea where the name comes from? Does it makes sense to
change it to something which indicates what it actually does?

	Andrew
