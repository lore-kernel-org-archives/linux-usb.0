Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590592;
	b=uSu/CjYmw7FZYfc5c27UqBk/KHsk+DkLCRK81XGyPVroW76TrdbQhCKm7z/Emlz5x5X3
	 hnFytU+DX8V64LIALMMn01/MetO6gqHdZlFu6CWKP8D2dADgYYOwEV+Q+CDXNQMJGyAxx
	 j0kZeeDgSbYFSAXXJ5xN0PTCfyBCATRh75ma43VqUUb4ZhHGQzVLjTKs/hs9v06g52WK5
	 c6Md1wVrLNmfg/PXIU1I5oUjMeVV/1+wb1nYU6eo2hypNW6zdeytZjXd0QAsE/cgqdvGN
	 Cgar7Q2YKYJvTrw9lumPLpOSnWuESh8PMKQv3ElsQr04gGTJ0FDaxV20oZre0aCMARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590592;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=96M6dlPrTGpm5Y3MDzpwYqxwWJfJHghTZPauXjmXcUc=;
	b=ia/AntaPzxvlq9+v7av5qLMxqaJrUNNtfhMUQaD3RgjjLNJ+Z6TNdNwMLydRPYp9hKIG
	 SpuI8udnWBbsZMe7/+cSXHdZVvzTT2aUPTIM8+KwIuwjH8NLmBMCG6bLjSNK4IuDn091S
	 qdjVvTiMmMUpL3guzxKic/CHu+79vpOu5EWXhp6GnIIhEA+1+iDzlrDYCRWHZC6gQfhEF
	 QJmWlC22YfXQvjONxYuUrLB++eZYmn5xlfo13sjNCNTdrYnD5Z7BfmLUIO/Mm4Iyjhwxj
	 9n/RS85LrMdMRIrhbSJI6ITmo5XiHwlqsAIa+fzEBGoC7Z2dK6pplfq++sl7snVa6Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="G/6fHkBK";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6738E606A32D;
	Fri, 18 Dec 2026 10:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6738E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=G/6fHkBK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=96M6dlPrTGpm5Y3MDzpwYqxwWJfJHghTZPauXjmXcUc=; b=G/6fHkBKjLY/ZVmqyyyjKinz2L
	7oWkLf+VaPRJVJ8/dYucAEvx/pVambSuV0xbAlgiHS4zFVL6Pv5C0trwP5i1AxLXisdsQs45DztbW
	ob+Zf5swP6vy4AvdW8qhYGTXdtpPOSDpuPVuofQ5lOKQDmbF8kygLuj8U+gGdDiB29Yc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeVQQ-005sHc-Va; Fri, 18 Dec 2026 11:42:58 +0100
Date: Fri, 18 Dec 2026 11:42:58 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: mail@thms.de
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Hayes Wang <hayeswang@realtek.com>,
	Chih Kai Hsu <hsu.chih.kai@realtek.com>,
	Birger Koblitz <mail@birger-koblitz.de>, linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next] r8152: Add MAC passthrough support for RTL8156
 behind Lenovo hubs
Message-ID: <0997d455-d138-4ead-b221-2799f6bb7bf7@lunn.ch>
References: <20261217-r8152-rtl8156-macpassthru-v1-1-91a888678c7e@thms.de>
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
In-Reply-To: <20261217-r8152-rtl8156-macpassthru-v1-1-91a888678c7e@thms.de>

> Add product ID 0x8156 to rtl8152_supports_lenovo_macpassthru() to
> extend the existing Lenovo MAC passthrough check to RTL8156 devices.
> As with 0x8153, this also affects standalone RTL8156 USB adapters
> plugged into a Lenovo hub: they then use the laptop's MAC address
> instead of their own.

Which is a problem. MAC passthrough nearly always causes
regressions. All it needs is for somebody to report that their network
has stopped working because of this, and the patch will get reverted
because it broken somebodies system.

The only true way you can avoid regressions is have mac pasthrought
enabled when support for the device is first added. If it never worked
before, you cannot break anybodies systems.

	Andrew
