Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354755;
	b=PMleH0v4DLbDH2iJC2ij8XjY/KaQixqO8VX+40xGrgLxFWTQ+RXkCOKrmsSCoX6YzTVq
	 X+zQR+CNs+RYfDd+th/He9VVBZ18si8M+sK1UuGZjR05kJu+eMDa5JCug1barc2pgO3SQ
	 DI6pS+4tMdvnuYoeg/yQj+t16eq7e5oDCP0QsJRDCAB0Wa3X8tTP35KmE8oJv8to8IUi/
	 iZm8Caz1LCmbV0BLuFf3klZP9Y9huA+i8sKPHXYzOQqewW3B2L3aNXzmceC4nGOpu3bco
	 1rv3Yov3rxcKrKAMdgK5WC5daMyadmRO16utAbvTI1RhQkTft6pfZsNamKb6sXNlCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354755;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0qH88u7RR9OzBLtMAzGsnuOcpgFoJzGw+9S8+DPmpZo=;
	b=e6loQpiuJqr4OrYmRk6t30b0CzC7J87Pxf3cO7dSZZMduTbHxEs0gk7KcS+GW1Jpb8vi
	 NUx85RG7ZKSt11bSR+toQ36T8WQZPyq3AkXQ8l09AUBXcELpwatc4gNhEhJ6e8LKPljoD
	 jicmFOPfy/EHIkEqTtXB67CcvtDAg/xwDSepOeYCHOd4nlGWpYlccHd4bum50K3cG62Mr
	 F6yYeDaug0NU9WIIRXxhjV1YikI1q/yU/mQvzhkFU6pE8CmchXZwlvon780NmmXbGItuf
	 xikmEnryHEX5bXAB/6/EkorXtvrA8U6kIb1ubSv8rXW2HCb7TaHJ6ZGDDxd+EcSuvOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cnqqvBn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5078606A322;
	Fri,  4 Dec 2026 03:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cnqqvBn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C4E1F000CE;
	Fri,  4 Dec 2026 03:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354755;
	bh=0qH88u7RR9OzBLtMAzGsnuOcpgFoJzGw+9S8+DPmpZo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cnqqvBn6c1NlphneJzuwyTQzsnX5fCxFbfQrw127Dg7rHBCeYgnljhDIAgAS48z7E
	 GB9a2/Jd6dbSqvNNzm3BVslKJfyjHbxPg7hoBy5lwISbnDkS9L6ng6JmfurLS+I/7k
	 1q1sFPb25VAXvrv4j97M8ZFCp8+T+p+x6R8VLZcs=
Date: Thu, 3 Dec 2026 20:26:11 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: AceLan Kao <acelan.kao@canonical.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Benson Leung <bleung@chromium.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Pooja Katiyar <pooja.katiyar@intel.com>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Johan Hovold <johan@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] usb: typec: ucsi: recover from silent PPM completion
 in sync_control
Message-ID: <2026120303-whoops-catty-c010@gregkh>
References: <20260901022754.3102934-1-acelan.kao@canonical.com>
 <CAMz9Wg9NDqcZgVobYRDD5OFHe-28xX4X4w5wfq05DJL1U-fRkw@mail.gmail.com>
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
In-Reply-To: <CAMz9Wg9NDqcZgVobYRDD5OFHe-28xX4X4w5wfq05DJL1U-fRkw@mail.gmail.com>

On Thu, Oct 01, 2026 at 11:25:53AM +0800, AceLan Kao wrote:
> A gentle ping

Please rebase and resend.

thanks,

greg k-h
