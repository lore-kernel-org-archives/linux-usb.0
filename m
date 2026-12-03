Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355393;
	b=knsGZD7L8lAc3iNcM8b6RJm1uKp+1j0B5zzksUcxOXhuZll42WWjA8xnxkm8gQ40skdw
	 fcCIGUg9nAygfqSKeR1S6YtfIOdiWyYlhavF5ekiWeqKImyq0jGf0XKxxRFth3V/rRFB5
	 bv7aEzZU0wjFNwA7YgVnfJJPUVefU8LtZnZqe29gZRVHWmUzRXnhEwljoHRKklDmwAYeC
	 Mt1XQu2BYmtzuBfvrWlmk6hLi6gd1kN/qkRHAO9BTCVCCvOB9pmkE1bF9q6+z3Yq2DWY5
	 DfTSO253A5dItRwxK4xMgqTfhM+GaWe+5sS8BD0WHsUY7HoEeaunFwCbkkhKNoLv3Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355393;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ec8ABIQVN8a0j5C7avYmLEf2z273vIyxytYH42J9yrk=;
	b=rYyB0GKRGTfK3G0AHi6KhCnQa2RodktQ3reD2ogPSDsuL3gdDDWZb+Lwj8Y0elFLdEdy
	 aLAlyd08Rq5WrfP+J7A5z1XvOkTM+VT7E6vCaHsILVPU+pw0zUNYSIwBoQZSqQO6OArNa
	 hM1U+nPJmFjuU0m753Qfzsno4ZOMkNmh2scSBhho8BzYCTsp0eBJljuT1sqWmu9K0BCpa
	 b/snwMEXxIYg1Hp+U4hXF5k/IfrroXmECKFuZoFMgqWW8+fZj0FPYw/fYp2IipTM7USqP
	 MLnmNm7HWcVxSPbyBwDBkWqSVObgGQcLSLiPBRnoQ5wut/swauvFSCkCLmBdjVIuyVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ual0kLuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C84606A322;
	Fri,  4 Dec 2026 03:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ual0kLuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB551F00897;
	Fri,  4 Dec 2026 03:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796355393;
	bh=Ec8ABIQVN8a0j5C7avYmLEf2z273vIyxytYH42J9yrk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ual0kLuDiJXI3VciDCBbgVVAICvAnCmXgIHidbtRFLOYQTaaFr9QXk4xLzf/4is6J
	 MqMVi9nrn3bEhkEOtvSqJkdZBW4dFVAhgXlClXRsrVrjst2T4g1DE5mG6zJSoifpQ0
	 cR98BP6ObNGkhyLy2Asjv3Mkh7CzC9zyb2eMuh24=
Date: Thu, 3 Dec 2026 22:33:20 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Brian Masney <bmasney@redhat.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] usb: phy: convert to subsys_platform_driver()
Message-ID: <2026120351-overblown-overtly-77ce@gregkh>
References: <20261106-usb-subsys-v1-0-3a86369c3f86@redhat.com>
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
In-Reply-To: <20261106-usb-subsys-v1-0-3a86369c3f86@redhat.com>

On Fri, Nov 06, 2026 at 07:35:11PM -0500, Brian Masney wrote:
> Reduce boilerplate code in these drivers and convert them over to use
> the macro subsys_platform_driver().
> 
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
> Brian Masney (3):
>       usb: phy: generic: convert to subsys_platform_driver()
>       usb: phy: phy-ab8500-usb: convert to subsys_platform_driver()
>       usb: phy: twl6030: convert to subsys_platform_driver()
> 
>  drivers/usb/phy/phy-ab8500-usb.c  | 12 +-----------
>  drivers/usb/phy/phy-generic.c     | 12 +-----------
>  drivers/usb/phy/phy-twl6030-usb.c | 12 +-----------
>  3 files changed, 3 insertions(+), 33 deletions(-)
> ---
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
> change-id: 20261106-usb-subsys-8f41bd9464a8
> 
> Best regards,
> --  
> Brian Masney <bmasney@redhat.com>
> 
> 

None of these applied to my usb-testing branch, whad did you make it
against?  Can you please rebase and resend?

thanks,

greg k-h
