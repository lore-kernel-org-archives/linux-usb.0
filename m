Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367652;
	b=i6vlC1m70ONuL5Z3uRGAfq85T2ktMfS0xl09Agab7vBel79wxXG7/xyQjza5oUkoS0VG
	 DZ/Z39csYq5iBoJIjvX7OiLpRp+o9BIi3e7o3dLNfIqgrUj5oZDgYGxzyCou4S0FdNWE4
	 toQKXwTko2tFE6NboARVpj6A7E4fw+ndyqnTxA9KWvOl2Dq4C30YMiVLS1DHpWau3zODf
	 YUTzXo1OKmQN/FGw66iI6NJAR/GtN+KKp4bVl4l3r4PYwalrdBFn0+Vfp3YlZ5wkPJtLe
	 5FSGwzrAts/j+QlpLxKZICGfjqBvSBN/cmKBC7QxCXX+VQ6FsPCF5cNqeA9vhPe7Tbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367652;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qQ4pgaAsje//Gw0Bava2X6cmSTq2VhcEb3KA45Hfw1o=;
	b=ggfcE9GOfAXThqg24NpDg3eqYjzDJ0dBJZehSA6aemVyhA6mJswpjYnsXEgJ2iCXPvKC
	 WpkE5S+4KsRINLwFrbufpBfoj5jMstDujQIysxvkkRkO726MFN4lb2De56e1sF5C+o+cA
	 Kvj3SliV2jdkfu8r3A2mZ9Y57WTdt11Qjfz3VZ2PLqYYG5X/r6KiNJxPHL67GU85iKd2F
	 w9QLQj4hut8gSIWK3L3w85PLPgiLMDX4ykbAYvRSpUP0cbLAMfh6vGcYJrokWifiSqZ4r
	 gQGVe7kX3iinJMKsbWryCQLyZ1qpCdQxJsnQ98Wu6czXVvcYuWFw5emKxRtxZ0gTxPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCSTrUpO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10297606A33E
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 07:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCSTrUpO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFFFA1F000C2;
	Fri,  4 Dec 2026 07:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796367651;
	bh=qQ4pgaAsje//Gw0Bava2X6cmSTq2VhcEb3KA45Hfw1o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TCSTrUpOkQoVRTMSDk9MNLYG4ZgXrGJjmg3NW3hvPlLgQaCL9pTKrEwad9I01Dl4G
	 eCO+zZe1h9j7JCaWoXe0o+tAcen1lAGEaYfDnu9lqdTGSLbpiO2M/xF7zOp8FELZKF
	 cA8EPEojKMrQPxdfHAMpyYAskMkE7ojKccPnA1uZgOYtvngXtqktSKpjHsMPuHfPyz
	 MwI+cpGq34YgPs7VuyDf+xXcwWHe/QyeIdI1CCbAJpuGOA3673R7quDTq/Lb/cZHWS
	 c1ES2DEcwzNVjffAj5xMZiDYUebCxZINIGLNHXRwaF0JBWMcYAbV/BWOg/L/zn08ib
	 cbMLjaB+7sw+A==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xZNHl-00000005RWh-1qn5;
	Fri, 04 Dec 2026 08:00:49 +0100
Date: Fri, 4 Dec 2026 08:00:49 +0100
From: Johan Hovold <johan@kernel.org>
To: Bruno Thomsen <bruno.thomsen@gmail.com>
Cc: linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH] USB: serial: cp210x: add ID for Kamstrup 1900 MHz
 frontend
Message-ID: <axJlIVOuS4iQKJ62@hovoldconsulting.com>
References: <20261203195406.11600-1-bruno.thomsen@gmail.com>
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
In-Reply-To: <20261203195406.11600-1-bruno.thomsen@gmail.com>

On Thu, Dec 03, 2026 at 08:54:06PM +0100, Bruno Thomsen wrote:
> The Kamstrup 1900 MHz RF frontend module for Wirepas 5G Mesh (DECT NR+)
> networks uses a CP2102N to bridge the UART of its nRF9151 to USB.
> 
> Previous RF frontend modules (444 MHz and 870 MHz) used the built-in
> USB of the EFM32 Giant Gecko and are not handled by this driver.
> 
> Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>

Applied, thanks.

Johan
