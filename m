Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986605;
	b=mH/6KVTPD3PERnPvSeWNQxT29AE6cmPgaXIFw5A6WkpIRd2uGQge+s/bduQY0II4wUUw
	 dKsisuEtHDxdfgUkitZrsr24afdo7OeN36klpsCYxX8AHSUSscxvZWRUfyr/RuJnLb57O
	 50VDrjC4Wj45fZ3L1N6jUyodlL08Wuwac3zKzTTvRZ+Jaru2ZH4aEC7GsE+hYyFrvK/CT
	 BwD0QgDUmyVB8byIVtc6R74vwJKWx+rXn1epL0OgmgmTss0M320R8RmdnRQpDn76HjGHL
	 xxkCCFG0F7HGp5vDfQtrY7UhbF28B4j6jzUqG+WpVzH3v+Qz0oncBc3Z9xMf5MIGXMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986605;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qyD2bM/t4pLopX3Jhnpxv6ya8xmUfVlAuAjulo860KQ=;
	b=rbMJAxqRbQMjh1PJC8hkdppPSnM2MO1cXwmgcSDrDk/kg4EEl8FNMs/0Arm9+QxfqIP0
	 iFe/QCy6Na1Jhzi02XsvAGoBTnVq4AB8YE3d/8cBgFDkuJUNJRD1ZR9z8jqf06RiWY/S6
	 STURi2B2Jm81w68GTlXsc5nbyy6cQhRAudUIxWDELgZxQ2LgGNb2jQ2rTHPsY/dATQ40c
	 27MYBpybRez7pn5HoTsoafbHPzivkDuPaidzxpe062eJe7vr20fFBcEUsSM18MrwfgN+P
	 RLd5sAbH87vrqp0Vhs6VOXAqC3nTDW1sSLVklftmm4N71RkvrlrZLnhEX8++XFibv4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=49CHXPHj;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7D0606A31C;
	Sun, 29 Nov 2026 21:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7D0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=49CHXPHj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=qyD2bM/t4pLopX3Jhnpxv6ya8xmUfVlAuAjulo860KQ=; b=49CHXPHjURBp2qs7Cpzx+9J+af
	5bYIMM5WfN9G34T/K+p+U9oDsXg4Qz/fwKeYQQOfHDeGdZ3lR2Kr7iEHkH7OHaAKaNl1lPQwNP0fs
	VFTsKybvJoBTOhfMU2KjG017g5q2OpoBHA683vGu/b5X7FGAIiJM5xmdQJ5Y7fS+6C8c=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXm9l-002Cmw-Ep; Sun, 29 Nov 2026 22:09:57 +0100
Date: Sun, 29 Nov 2026 22:09:57 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Birger Koblitz <mail@birger-koblitz.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 3/3] net: usb: ax88179: Enable PTP
Message-ID: <880e060a-0c60-4f77-9836-3d4cc6c3658b@lunn.ch>
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
 <20261129-ptp-v1-3-8148c402beaf@birger-koblitz.de>
 <b0be6f63-f8c1-4d6f-99a1-bf709e70dfd1@lunn.ch>
 <74970c25-597f-4a33-871e-f46db5606acb@birger-koblitz.de>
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
In-Reply-To: <74970c25-597f-4a33-871e-f46db5606acb@birger-koblitz.de>

On Sun, Nov 29, 2026 at 06:24:39PM +0100, Birger Koblitz wrote:
> Thanks Andrew for reviewing this!
> 
> On 29/11/2026 4:48 pm, Andrew Lunn wrote:
> > > +static bool ptp_enable;
> > > +module_param(ptp_enable, bool, 0);
> > > +MODULE_PARM_DESC(ptp_enable, "Enable PTP hardware timestamping");
> > > +
> > 
> > Module parameters are not liked. Is this needed? Why not always enable
> > it?
> I was not aware of that.

It might not be written down anywhere, one of those things which gets
passed down from generation to generation via the mailing list.

module parameters are hard to use, especially when it is builtin, or
hot pluggable. It is messy to specify which of the 42 different
instances of the device you want the module parameter to apply to,
etc. We much prefer ethtool, or similar.

	  Andrew
