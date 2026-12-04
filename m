Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378845;
	b=G+QDklYbsqlpoAAWcK6AbLNtoc2uNCnYORiKjm8yTKD2nepbzp98PIjDjouDLb0n4Olc
	 eq7RYjEPsoWl2JZ/pCIW6TglNgeYAj78nXxIF9LYyGr0e9kOrSwVeDo3QErICq9bjdEGv
	 Wh7jPv4CxHBkKaeX83mi/ruQ2aScBG6TXjT6adRQFsPhGdvk1/Zelhc81sfCly8W5oSSw
	 aBzafoeaXVGt10k9gbUmB23bWI2mAWfyCenbITEpq503JwfU4VuJdA1AMdt3/vOOf7h3C
	 m8+1Suoal9pd+LzQYqU3tgwEFzClVPQ1jO0cAGhV8apxNnUEKhLjWVsxgMOf++GF62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378845;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vQ3ZNQfBxhaWArURZ3rS7Usi6NALPTn7DfBWDsa/84g=;
	b=Ery/InPlFnWwKNJElNpQSo8E9O8C/KUpbDShL9YXJtwFGr2y+psvvBk5Ww3zlogVvfYH
	 /MJPmdpRk5Zvl97MMbtVnPr2qJrWde6YXCCAwtAkrSwFeUhNFtO5z4bpAdDkDir63ApzO
	 PaTVdYOJ207LWiiyIsZ5P7YbJ31v3l2PnD9UiOwI5dLaNJpuLg9U+NCAaRw1ez4QaTOS8
	 k4Y/gb2vxrAmRDSUw1/erh1ZT9bQkCrALmvaiAAE5/z5qU2zE1FfS9xCnT+h5I4ZieEIC
	 kRwCwd/EbaPWIus7O8tMjSqOiVZ1eSGJO2MGikPDgixTA7Ej7qEAImY9pyLMzSvljFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WMglF6XD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89185606A333;
	Fri,  4 Dec 2026 10:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WMglF6XD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55B11F000CE;
	Fri,  4 Dec 2026 10:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796378845;
	bh=vQ3ZNQfBxhaWArURZ3rS7Usi6NALPTn7DfBWDsa/84g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WMglF6XDQENkecnLn+8q7AZ72LwaJ3Ha46Vjg6DygPM4/DJxnNP6xD8EeSp80/LlG
	 9JG0NizTirB9CNTdxIbYyqpTQT1m4dpoytAtrZyjYsgmreYGQdVCMzC96j/uOdlTAV
	 kBjo7xI1jEoLo47WvXRxRXCjewg7NMxk5vXTlgfY=
Date: Fri, 4 Dec 2026 18:48:23 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Yang Siyuan <hsyysy@163.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	Freimut Diener <freimut.diener@posteo.de>
Subject: Re: [PATCH v3] usb: phy: generic: request the vbus supply only when
 it is described
Message-ID: <2026120400-designer-unselfish-c1bc@gregkh>
References: <2026120440-partition-darn-c75d@gregkh>
 <20261204092938.733454-1-hsyysy@163.com>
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
In-Reply-To: <20261204092938.733454-1-hsyysy@163.com>

On Fri, Dec 04, 2026 at 05:29:38PM +0800, Yang Siyuan wrote:
> Hi Greg,
> 
> You are right, sorry -- Fixes: only records the commit that introduced the
> problem; stable needs Cc: stable (or AUTOSEL).  v2/v3 did not add Cc: stable
> either, so my sentence was wrong on both counts.

I have no context here at all.  Please always properly quote emails.
Remember, some of us get 1000+ a day.

