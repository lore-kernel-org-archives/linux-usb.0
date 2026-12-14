Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236944;
	b=u5wCVHYsLPJWKg94gb7G1TYULMSUJB+EJAPKrS5cs/hQGOPfDq6AOhxWyOsFdpdKmcp4
	 OdrYUV1EIc+VFbXlO5l/nQ7CGI0qLYD7WD/tEXgZWzUd2jkuA+1q+asnXR6HPs/VxIDzO
	 ORN0qU/rhxgUc7It7g6W819Z8Nh+Ncjmtxjyk6hh0UAYDNCI03N1U3vmlyxi+SYzm4HKk
	 czRTYIrNRvWhGcpN1dY7MjJPBd3UpUPraJNmqt6csoPk3h43fqEySo2h8Q32dd6BQjdp4
	 BR8tHYRI9I0prVGJXIGI46dXMdqPH6pgyYJPSf4byvvf2ZbjhfsE3qD8Mad6GviER5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236944;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PYvcm1VBeESo0t/2hk84xtrGAGIhnXuba6zprKOAyhM=;
	b=EX+x8AX6NqxUa2GODv/0RMpgCUcjLtaomcyj/bozcOj0Vc6boArxzvyVuMneGHqvfxdv
	 tWos7AIzXWfqN94ro8OH3bahUN8pekkfvMKcsiR7xmFQ4nZEfbDgLS1dZMiH/8wvtDubZ
	 f6RqOWrWU09Ok1icBHhsRrKPp8vjJ8UFnPml+Kuj+Zr2Oc/1sCuFGv5bj6dU9yVQJnbsH
	 9LDSh4KsFBSuprVtJkcYNIVRXxLnHn334kdDFzhun5OZBr+cHRs3jM/yEp9xOMFnug8mw
	 6cNOHVXNwNJUq4ydG0FC4Bv4U49CFVf1Sy2SRUOYuloj9vbUHnzD6qRq0+vxWfCTgaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OJhjeupv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8C1606A33A
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 08:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OJhjeupv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EFB71F01569;
	Mon, 14 Dec 2026 08:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797236943;
	bh=PYvcm1VBeESo0t/2hk84xtrGAGIhnXuba6zprKOAyhM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OJhjeupveFxfJZ0MMysAuCTeuSQr7BrQKDlAJ7d06t8tTHqHo4l6q0ACSgtTGQODm
	 3usmOzm6Zp7tky2GtDFaOrrl0SOPa95yjHA++sLZkrSyCRD0kicPzKgTAic3aMlPBY
	 04yNSZAQFo4PHFFtsKOOMwSzz0qIHL3y6GtfPx5c=
Date: Mon, 14 Dec 2026 08:57:10 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: T Saha <tsaha231003@gmail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH] USB: quirks: add USB_QUIRK_DISCONNECT_SUSPEND for
 YSPRINGTECH mouse
Message-ID: <2026121430-catsup-mocha-af21@gregkh>
References: <20261214054837.25070-1-tsaha231003@gmail.com>
 <20261214074717.29978-1-tsaha231003@gmail.com>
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
In-Reply-To: <20261214074717.29978-1-tsaha231003@gmail.com>

On Mon, Dec 14, 2026 at 01:17:17PM +0530, T Saha wrote:
> Hi Greg,
> 
> I prefer not to publish my full name in the public git history for
> privacy reasons, so I won't be able to submit a signed-off patch.

I have no context here, sorry, please do not use llms to send emails to
people.  Remember, some of us get 2000+ emails a day, with no context
there is little way for us to know what this message is about.

thanks,

greg k-h
