Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354557;
	b=hzXjAXGAUnYeHW3JAwTTA4SHp4rs4rqXVHE4xnJoUlYKAmp6dzMM5br5vHEoAFvX622z
	 Svkay7QAGD52Se3eCyJoHzebPCOH3nzl+CGCEcrU8LeXEMjHW0t+6hcKkt0LEs02i9xXW
	 nkXaFIiTMxRd+3Mt+c/dhq1MBMI5CGUCb0Ul6w6X/RDqoAqRjxGGC6h4UEzOfc9V8i9Dq
	 9oyz1TEqe7FSdymVUXLilIawnsh5xVACwXrq8t6STol2fPc8VeiK8gnsUzR6Q81KrnNvp
	 QbF8+F22sLVfowCriaziqGjZYv2+ZQtVqYghHGnpHs0FDN+o+k98DXqMjkhj/hFwyIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354557;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vpe7tA/zLpvusieeTtiRtJnvlko8diUm4kE9ktR/NDo=;
	b=dl3fJF5I818nNZlJmXEEmDuOryBCKZewigdcK7VCJraOBv0KUaQ9bbsuLpO8qDRjxj/c
	 SSviopgaa41F958kG2LqKn/y+OdLPF8MJIffNemPBHNfG1omgNFZkgWlh10sRJhdrsZuY
	 FpeC8BCXUnJHy5JvOnj9SELKNMvwrJPSBQLuMAONxqksBO8Aen7BapmTE0UR7WUF2JPmc
	 q0R/mRAmXQ0ERcPcMHzlIhHa7JJnYG97ue/VGHtsMRIRaDHeCDCdX7Rm3pL6BQza7+m5p
	 ut3K1bA7MhELOqS6hooApqUUt7P7iqnnvucUT3SO0bnbC53oGRw++MqUd7Ta6VY9Ptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CV+DFMLY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6403F606A336;
	Fri,  4 Dec 2026 03:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CV+DFMLY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6EB1F000CE;
	Fri,  4 Dec 2026 03:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354557;
	bh=Vpe7tA/zLpvusieeTtiRtJnvlko8diUm4kE9ktR/NDo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CV+DFMLYWkhXJwgbj6swBmqWmbgajsZevvvYI3jfiJpb3NfbFZiV7dzrjJYDAudu6
	 zgN2PsypnEY8Of1bJVAy2CodQznF6bvgoaP3lVlzDVlGXn9Xa51e+SLMsqAyjtEiGr
	 Tp09TLCgJ4vT1bJKcSvBQVwmZRlYk2qyS4xnD6T8=
Date: Thu, 3 Dec 2026 18:15:57 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Akshay Gujar <Akshay.Gujar@harman.com>
Cc: linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	naveen.v@harman.com, oneukum@suse.com, stern@rowland.harvard.edu
Subject: Re: [PATCH v6 0/3] driver core: add enumeration failure uevent helper
Message-ID: <2026120336-buzz-coronary-8d42@gregkh>
References: <2026081843-overlook-spokesman-0c68@gregkh>
 <20260917164200.7560-1-Akshay.Gujar@harman.com>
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
In-Reply-To: <20260917164200.7560-1-Akshay.Gujar@harman.com>

On Thu, Sep 17, 2026 at 04:42:00PM +0000, Akshay Gujar wrote:
> Hi Greg, 
> 
> Following up on this patch series.
> 
> Link to v6 series:
> https://lore.kernel.org/all/20260802233108.70950-1-Akshay.Gujar@harman.com/
> 
> Please let me know if any further changes are needed.

Please quote emails properly.  What email client are you using that
strips off all context entirely?

thanks,

greg k-h
