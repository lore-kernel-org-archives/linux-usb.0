Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784112;
	b=W76zdGC4NBkWh/EeS+phUyxiqTSzO9p1oPGc79u+6C+1Qok+DWr1ZLXG+/oayD5Q3KqZ
	 udNYNCJRKWbgTduTtSZqFFzjfEupK7XlCPS4RyGWU+GMHLaSTpryPJVeDjDOytK78ukPq
	 Bmq7bHUDp8S8lcBqnc3+QWPXKvx5YwY7Ta+ViEuEwNg9o6a+eznzx8lhncVn3KOwGSNhJ
	 RjCrKZBzsG9D460l6c3QgfFdoHRghNAB4VgBHEYNJxxeQ1MmWKgs+VsIuod0YDfdi4TzR
	 +bkwP9MLShWI/e4gVoNqGqT+3nzff2rnHCYyKTW3Wv3DontBqtKQ+ZY1/nCaVP+3G+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784112;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i3T6n4h5rOOZJHRvuIdAEFkEKuH6+wHK3iFAA6tXPMU=;
	b=AJL9Q9OINbHWZ5wqdhLyY7z/6Nn6qwXKoSxMeqMHZBwRh0K2INcmiG+2rQQyu0n6NpXU
	 rvEDjpO6JH7Jsr2OppE9xocsBATLp+QZ0yhKXXEikWKf84pBGmcjti7Zl8ueSGZYLOjsr
	 JumSOSihXLpcbrQU2v3pjFc8etL883QJMSNGo/OLVJraAjAXhiQt+L0QztHM405mBbiAa
	 WgkLycetIrdP/CK8A6QIIs7DaD7ksaWiVZadwkVIIaeYmoG8xkdnGTYm7oyL/6LN5d9SR
	 vcbA3ilGtMUVjv+CbfWU/TvDpbmKz0feQDoJAaZzvWX3JJi1CTNrtyUnfhXNZwVqiiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDzcP9Wt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7338A606A31A;
	Sun, 20 Dec 2026 16:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDzcP9Wt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC20B1F000D9;
	Sun, 20 Dec 2026 16:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784112;
	bh=i3T6n4h5rOOZJHRvuIdAEFkEKuH6+wHK3iFAA6tXPMU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BDzcP9WtoRsC2jbuy09ZOQlNTwDdvdrzY/bKp9TS0feMO9e1e4GRP6FZXiydj0FAX
	 9VFw4eySBsj1LwoWLwWraLd1zkw1MdFBzv+07FN+2jtS9v57R0crqjs7UzjRF8XntC
	 ujmDhQI+G0vSbhdB0AhzC81Rj8Ssna56Qclt4fkAW6lbXG8CMaQXQ1H0QHyXzC4VvM
	 T9CNGotDv+5v7K2zswfzQdwLY3ObBw1HJ97QihfYeFMJ1p01wNe7u7RS6MFsDd4EVr
	 yR2BtBJ3PtUEfv0b045SKQqF2kn7iFR7W2scdfjXPfNdBtH1Te+YjMwTeQC/7M4diM
	 aFWqSXt4AOUPA==
Date: Sun, 20 Dec 2026 08:28:31 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Birger Koblitz <mail@birger-koblitz.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 Benjamin Larsson <benjamin.larsson@genexis.eu>
Subject: Re: [PATCH net-next v8 0/2] net: usb: ax88179: Support
 NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A
Message-ID: <20261220082831.57b7f2f8@kernel.org>
In-Reply-To: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
References: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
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

On Thu, 17 Dec 2026 13:51:55 +0100 Birger Koblitz wrote:
> The AX88179A-Chip family supports reception of the FCS
> at the host. This is configured by enabling the AX_RX_CTL_DROPCRCERR
> flag in the USB-adapters RX-controls. For AX88279-based adapters,
> the flag has already been always set in order to receive
> complete frames, however, the FCS is not necessarily usable, as it
> is only part of the transferred up-to 8-byte padding area, and for
> some frame-lengths only 2 of the 4 bytes of the FCS are transferred
> to the host.

Looking quickly (trying to wrap up net-next PR for 7.5) - small races
remain and the spinlock type/consistency is new?

Earlier bot raised using ndo_set_rx_mode_async, maybe that'd be a
worthwhile refactor avoiding all these locking problems completely?

Either way, not enough confidence to make 7.5, sorry
-- 
pw-bot: cr
