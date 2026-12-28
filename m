Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527753;
	b=zrY4Boj3nLBCdi7DhDZVGB1wDQLz2MUFTFgdUMyk6G/fWE93yN6tUxpspcxUnDU1EmF2
	 AdKq1/2OSZoGU2RqpuLYuNHne3u2DN2TWImEp8AHC9yYTMzISBbK27puLs/u2Y4gEZY+b
	 d+ZBFbMQ0Ncq2VZ1LH1lQeI2N/BkTFYG48z11tatCuH52QWKPCRPkqTRTWxQgVhM2P3lt
	 4I+fmF7ryqRtrqAErmnSaygAOuQEhwOg90HpGCsFHr69pyisTWK4hfSPivA4qr0qM/s8z
	 JIK2fGTkXFsYjuTY2q8kBmvkc3SbM6hdsgRhgNnBhY6cPIblI7wv4DyF3aGhAsjhp0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527753;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/TC/ZY0m480XqBuxaFfZ6qFUxBMPz3C/C++Qtd+2xWw=;
	b=n3VHxPJ/uiYFMSK+mgFJGOj5rvPwgVPncgvTVocivoF6jOPSv0PGeDkcgQ4TAcE+DwPK
	 1qUMtIyaUor1HvTxjln+nzhzSzbv8VHvDrQbktO9f9F2sVgdrIsx1Yr1ROGx4MRSAWfrH
	 NiL4NCJtK7ulErjbNfddDmpLQcDjF/sLzaOaL63vHiy+Xo/tvCua1hFzhbyeUONjeWf7f
	 JqSTCr8Taft4r0pddHIboToGg1oOTp9+F45QU+Hn0f2u5rzNoK6iAjVwe41ztVDFjxpSx
	 EmkSFdfxMZCcEB5QwL6vDl2Z/epMyUt1jh8PKU+qQJdSYTJEKYE9EfzEwZ5uonPAIZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VvkJjkw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A75606A683;
	Tue, 29 Dec 2026 07:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VvkJjkw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75AAD1F000D9;
	Tue, 29 Dec 2026 07:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798527752;
	bh=/TC/ZY0m480XqBuxaFfZ6qFUxBMPz3C/C++Qtd+2xWw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VvkJjkw+IlXWerB9rd7SqqDGStnYr5WMWkPy6+mxv2m7+rQH2O8beISL8qRKB7+hJ
	 kbqGjTnHxv8IqC6Bd1a4tBzfEDWz/VEcon2U9H+YpMRr1GoR3MC0rAtAkB4hZDq5IJ
	 Vbeswns4QEB5NfQaAvCg+SNcfCyy8/i7um23Ct74=
Date: Mon, 28 Dec 2026 09:19:42 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alan Almeida <alan241093@gmail.com>
Cc: Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
Message-ID: <2026122826-enjoyment-sensitize-0452@gregkh>
References: <20261227212808.836130-1-alan241093@gmail.com>
 <2026122841-matador-quilt-e98b@gregkh>
 <CACfKefBt9mY5cHhx+EE0R3BDs9JCsoxy=ndzPb3YSCNbL-mfew@mail.gmail.com>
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
In-Reply-To: <CACfKefBt9mY5cHhx+EE0R3BDs9JCsoxy=ndzPb3YSCNbL-mfew@mail.gmail.com>

On Mon, Dec 28, 2026 at 01:39:42PM +0530, Alan Almeida wrote:
> > Wrong indentation :(
> 
> Sorry, fixed in v2.
> 
> > And are you sure this is the proper place in the list for this?
> 
> It works there, since it only has to be before the generic ACM entries.
> But next to the other SEND_ZERO_PACKET devices (Telit) makes more
> sense, so I moved it there in v2.

Great, but please do not top-post, fix your email client :)

thanks,

greg k-h
