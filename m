Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153521;
	b=fxGEu+5En4sQKdyQALWK+e+m370NQ/hZsB8o/2QXekxDHcA44rgTymeppDQSMWq3h/WL
	 i1z4+o30Ngsf81J0YOvf+FGUkHJAMPaFxnKDpLNFLFVaO2hWUOOvln9gka5YKBAJpBDwM
	 IDhOTfHOMoXTDeJdNPVI3jCpgKPyKzisanx1DvFKVEOUFWQ8TkzkNBSOwmRsGnGdQvo3L
	 p2WNOmDZJnz9RKSjnDX5y2Nxo0LayzlBiNYB8Jpmss4cX00cK1xEHnN2TMLRdfArgAL33
	 U7sohN3oUNMI+kmgN8dMHbyVUoVnoRri5Y20Sh0h/nOX6BRr+QrvIfDDhNRq80rzu9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153521;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pZKRIfubF+weOpRzhG2KO1qzti8SPSILtXmRbmbsKrs=;
	b=o8V4kSbxEVEpmbA8MeF72I+uC5yPTzbbbGFK8XL++2GyBiS399YPi+0a7I6S8QzFfzCT
	 SyW4lFD8aSn0OsFzlVGHxY5nIF1hHo5NM1eyXLBCzYxrbvOAHmSeP425Oh5oGS3pCEYad
	 Kz6I0qvNccw+fqoItZLvyjarDhs+VYscHOfJq2eOGnw/YANucEo0s9ud3EkYrfXl7Tv+z
	 YTFmnyVE4d5LFYRSQ1hyzMrnh8qQL8mD0Bff9eXwQPGci/iKPlOyqKobyJxd/1u1SABc2
	 zPYiuo2zem9gQcbe9r+EBbn8e0Dvn5UlT+OFhVHxBwOdLMBhjgAtXcIeGw2mxGLOgog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PvBi3Lw2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B824606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 09:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PvBi3Lw2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466751F00936;
	Sun, 13 Dec 2026 09:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797153520;
	bh=pZKRIfubF+weOpRzhG2KO1qzti8SPSILtXmRbmbsKrs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PvBi3Lw2IpLno61nxLzu/IEBMcmZAUULEaN5uds8rsEeni9aGjDCzXrd8lBFRyVyP
	 vDXwXQsRX8ejEDsftTfRVucGctk4zQRwCBrRDoDxkL68ZywxbYcc5Y1TxUMAT8ou1O
	 Rz5ijIv/kqQrQOQd9MuCcRRz0lC0Zs66nULGx85Y=
Date: Sun, 13 Dec 2026 10:18:34 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
	Suwan Kim <suwan.kim027@gmail.com>,
	Anirudh Rayabharam <mail@anirudhrb.com>, linux-usb@vger.kernel.org
Subject: Re: [RFC PATCH 0/4] usbip: fix use-after-free and cleanup bugs in
 stub and vhci
Message-ID: <2026121323-outgoing-flagstick-2f74@gregkh>
References: <179707125195.2941208.7396187423049414477@proton.me>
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
In-Reply-To: <179707125195.2941208.7396187423049414477@proton.me>

On Sat, Dec 12, 2026 at 10:27:36AM +0000, faycalbaklouti wrote:
> No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
> identity. If the change looks right, could a maintainer take it over and
> sign it off under their own name? The change was prepared with an AI
> coding assistant.

Again, no, please stop.
