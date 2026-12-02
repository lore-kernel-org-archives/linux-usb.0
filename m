Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195817;
	b=yO/z7Z+kwvxgTxb0QRROU9CtEMrDtnBGZGTFIqqWRzssxB7WV71JrkL6Gm43D5ABoJwn
	 1T4B35575NvMLgrlflXviwjjPKPP1BQcBhhZi2QBcjuurz3n4YmEdflp60b4LyYKgBR0p
	 VA4LuS4h2zleZYv3spCCUUwUC+nQa622aAceZ5pQV5wCNtnIaoMZqE9l4UthIAHudr1DJ
	 hTxOsN/VV3mY7FbV5Rqk6EvDhiNRTSQzt+y/CC96esVc+nGvwpTHS9WoO/KHV7HR+Few6
	 lYLW/oSE8dE7i0QY/eFZ5Xv7a4ih435ja+yXXnbNKYN9SzXccWXPr8YXqcEBDTE9H+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195817;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vJwvNINRMTLUJPmS4+bnStENCVijnsFN0vrKkDglrQM=;
	b=eWhjAZSHPTNDtktHH7di5lWdEW3JOyoI/PvneyOJdSSNz42Ja2MmXSHWPaoN4KcXLlmD
	 RAFIPUlZYso92FgfNtIEplDzcyk78rW9ZAWM5rLsKts3BckXzmtxld4bYA7IIbj9rFJyI
	 33rIWQ/A6xXynZHYHq1CSPqhqUf/rqrjR+PabVy6aHP4jBGZYrgj/+5vmSajjOu9Mjt28
	 +e+qBEXoiRnphQel7/PC6qzEiWUY6oPwxsJMi5NJOF6mdpoQmUArl5u+dMEqqdI9SnpkZ
	 gb4hlbADBUqnMS3vLipBc/+jaAtp+KJNIk1j7nYQsyyosUBvc56pkqlKVTV7dVJRkyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EcR8DEbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0246A606A322;
	Wed,  2 Dec 2026 07:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EcR8DEbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6311F000C1;
	Wed,  2 Dec 2026 07:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796195816;
	bh=vJwvNINRMTLUJPmS4+bnStENCVijnsFN0vrKkDglrQM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EcR8DEbUsShYmAyO9pEOhiAFJ2au/qq3z+fRWfK5sTDPtrKwOoHG3oRJPRqGs2LKS
	 4HDF67W5saFNLh00Ta1+8tA87Mh/WZVJYybm9UEZcuayfd6zQnx9jvjFx59d2zrNPL
	 uRO2qk5owS7uv9E7hoLjUfDnUq9UAjddiT2gSoGk=
Date: Wed, 2 Dec 2026 08:16:50 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Farhad Alemi <farhad.alemi@berkeley.edu>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>, netdev@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] BUG: unable to handle kernel paging request in asix_resume
Message-ID: <2026120207-spoils-surrender-de1a@gregkh>
References: <CA+0ovCgSDKiVasjoHRqR00+qSWp+9E1+aH8D3XEgO6L7GtpjPA@mail.gmail.com>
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
In-Reply-To: <CA+0ovCgSDKiVasjoHRqR00+qSWp+9E1+aH8D3XEgO6L7GtpjPA@mail.gmail.com>

On Tue, Dec 01, 2026 at 01:03:06PM -0700, Farhad Alemi wrote:
> Hello,
> 
> We are reporting the following crash (reproducer attached):
> Linux version 7.4.0-rc5-00048-g693c2e04e3f1
> Build Config: UpstreamAppArmorKASAN (KASAN + UBSAN, panic_on_warn=1)

Don't create "fake" usb devices and bind them to the system and expect
things to always work.  If you wish to address this issue, please send
patches to the driver you crashed here to properly reject such a mess.

thanks,

greg k-h
