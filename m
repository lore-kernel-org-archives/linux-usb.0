Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524779;
	b=C2ZfK9AAO3oHk+vqzoyjG4iDaqKMIUClwkfAVqK0347K3X9cYhSxPIrY+4lJyW3EFr00
	 j2gX6cJNpFJLxttKXuuSP9GzPMT9exANXACwQflbslylymxlxJIa97Co6G22EtRveqngo
	 cMktI7wrTI4++Xr9EaldNxB2nM+Bn4JVC5J/vSBAfjHBQqRcXW3Mae96ljxW+6SZ6RCf8
	 vDxUuHD0rmaq/g/RTB7DIEgh6zu8zaondhwtGsjRAcBmwviF+SHe6Yd8WGx10ZsXNQo1I
	 ux8jC9w6NMrhaIluIZV/T9hI61zNKt64JA6S76soRAIKpaaCCjPjzt/OsXFztxydBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524779;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VdNl5SRHL5ATRBWGW08IRIESJpB2VDuQQHGMlxShKBM=;
	b=ZxLmLUbPAb8L0i369wTh+nT543x8jZWWfJSNz3c7uAS7o9bKEiHYlWTZZGlo/82hI41W
	 O6uh+zzadakWDgh/CxNkRLjAzN9hhBp/um9/9jwxIAMzvXlHe7YEikjSbXIAChmmM2FPg
	 tNfJC3F/+GYZk3A+2hlnzWJSXBBD0n/eiLaozbyNkW9pv54EWiKovdQqx30GhVTEGLvqL
	 ZVXsXsgvWl+ZBogLROiKqF6ryIBiBNGGu+cjHETrEGSqqcfvWKEJFx3ok8uIpuMXsqLY9
	 yLvv6pfdY6c277QdtE8IoP6/3Bbkytlalg1fSs5AyWtLGrez45b2OoMHHFoOI6LaaLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lyUpkeff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A933606A31F;
	Sun,  6 Dec 2026 02:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lyUpkeff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4BB1F0092B;
	Sun,  6 Dec 2026 02:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796524778;
	bh=VdNl5SRHL5ATRBWGW08IRIESJpB2VDuQQHGMlxShKBM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lyUpkeff5Ye5qyhcYQxliV+U6+F3dZ8szrwil52MJamqVS4prY6bIq85mJYWPliup
	 ++jsxvamoEWCObMBSKEQyxaKm5zga4bgmkjjLrgutPMTWia7SZc535LKYYDKpsxaTn
	 sQAORXILZdzLJq/zg3oqzdInQCosJGzwy8yNsias=
Date: Sun, 6 Dec 2026 11:39:35 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Peter Chen <peter.chen@kernel.org>
Cc: Pawel Laszczak <pawell@cadence.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Move myself to reviewer for Cadence USB3
 DRD driver
Message-ID: <2026120617-unrevised-humped-7228@gregkh>
References: <20261206022353.2969462-1-peter.chen@kernel.org>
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
In-Reply-To: <20261206022353.2969462-1-peter.chen@kernel.org>

On Sat, Dec 05, 2026 at 06:23:53PM -0800, Peter Chen wrote:
> Pawel Laszczak from Cadence maintains the Cadence USB3 DRD IP driver.
> Move me from maintainer to reviewer.

Thanks for all your work on this driver over the years, it's much
appreciated!

greg k-h
