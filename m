Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772125;
	b=Dj2CgOU8lfiLqqqDLlMJ5qQF/BmaDF+xi41ShhiFdFv1nO0Q4fX0fZQWqLdRAbgeg6Kt
	 6S1qPSyDzUAf6xGUP+rim1JxfBUsk069VzCxuzdWTBWSBAg6V7DmHLoJCs4xdFmHV4FPh
	 sqGi3h3/IV84YkVdSlkIFALBmajk8DZguRDWoTRl+tOjFPgfYazulpSniM1k+4l2TqCWf
	 VMXQTV7YUUb+89qrtM0yLYmqkANwBz4DphZ6jezTiYT+LWG5G5BZLV9+uXkV3t6OcRD2t
	 vP7Hw6UVXHqh7B5R7yIca924RRihjlWlFUN1qyaa5M3D0/XMx5LYbJ1+G4FrXeH4ojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772125;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=03mRkgu7tskadLs9/i5R9fy8pyTM8cL1bTgAHi0PJR8=;
	b=5IcM9yDRs5ZLmhxmiIGPugyeWSx5QxV8f/JdS5uxKQo374XHTqN3CjdR3LxNvbnqU2Xk
	 cvcooyyQ+YLLmUuo9NDCS4AcD2teR/GQxAvCwQRReHeHlv5WbxbMt/7BY02TXjeU6vDRU
	 dxKXUPNxWSFD8fUH5O3uXF7XGYGP1HU23u4vDoUaK0yg+iUwpzvdbzbAw8uUtopaOkF/6
	 3S2lgK8t3nOqHHnfGP7/ZlfgUpFQGexwl1uOQz1sZPvIR2lbBWm3RhjCqR6LIpHa6IpYc
	 pQduKwo05L0xXISnu8WFQjzzVQzFh6F64lM0lXwCxq1MoxRfjYp/XXiMtC3i/3sA8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=YeL6WiQ3;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BAF606A31D;
	Tue,  8 Dec 2026 23:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=YeL6WiQ3
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B2199A03D9;
	Wed, 09 Dec 2026 00:22:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796772122; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=03mRkgu7tskadLs9/i5R9fy8pyTM8cL1bTgAHi0PJR8=;
	b=YeL6WiQ3ypkowEV+GNX2AC8X5MQpSazMdyFsBxpbTnYVSQ38jvcQRoFmNReamRQ0NCszBg
	cTLKGmAV21rrmAsAbUW0LShdr+S9t63+HxTeRAPYdLjMex3Vtg3PjZNF1WYwa5RzhNDVf7
	ywd7MUD5IyYCJxJGmS+uafMVuNy/HOIiILWGPHnhFFO1+Bh+LaRAXw+im4PFZhZc5Q/PZF
	0aXuiiWnGJId566GGU/AtyN/MR67awvmqbtfaIMyf/eLfT3nqVL4aDWzirBvCfB9YL0UGE
	yThJka2MULs5Q4WEZoLg44FAge1ahTkcFwAGZzAgMfeiStgwEF2CPQj/41cvnQ==
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 00:22:00 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: zzjas98@gmail.com
Cc: Steve Glendinning <steve.glendinning@shawell.net>,
 UNGLinuxDriver@microchip.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH net] net: usb: smsc95xx: check for a full RX header in
 each loop iteration
In-Reply-To: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
References: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
Message-ID: <e1e7601ed2daed9b3bc943b3beba38e3@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 7.12.2026 23:12, Zijie Zhao via B4 Relay wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> A short trailing fragment in the URB buffer makes smsc95xx_rx_fixup()
> read the next status word past the received data. If the length
> decoded from it is zero, no bytes are consumed and the loop spins
> forever in usbnet's softirq receive path.
> 
> Check the remaining length before each header read.
> 
> Found by a static analysis tool.
> 
> Fixes: 2f7ca802bdae ("net: Add SMSC LAN9500 USB2.0 10/100 ethernet 
> adapter driver")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---

> [...]

Fix looks right. But IMHO real hardware can't produce such a short tail,
so this would need a malicious or emulated device?

Makes it probably material for net-next - but that's for the netdev 
maintainers to decide.

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Thanks,
Nicolai
