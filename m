Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001799;
	b=B/2kJhSUtVQ0c5rRDoUSiaVJwi3VoxcnnEGULczOiE04e8RBGnFNsTHUykFQJyciUJfb
	 NVdWWj4spwKjoO/41bR+VLLw89vcNQitWorEgwrflVIMo+aVxIc9I+qdykg1pRC5mEl7A
	 BWbPniJZRZWph9acf3R70P6bGQs1AZjhBSNWx0QG/YGx7IFwLga34Tghd9USVNW6HWXtr
	 Cby1jKv2JlaE2Kk3Gg7nVLNqmFCRGAbjn/uD18HHil2sZ39Zx4QMqHOdV/vnmE7fUpwOB
	 CVkwf05VKK6UkGZ+hjnkhkJAghLGKFlRNM9e6ReoLxzsoqWSy0HKZSxznGGlcLfqd+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001799;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+zoH763PO5+MoBjI4h1Agl+ao8TGotpD0lssy1zm2EA=;
	b=kZAwkPilAzFOOi2N8g5svZVH+JMVN90knlPWy2LBm3lfQDPpARXdqJBlWvautb+Ta+wg
	 PX+Vyb5UhDfHQ8SFTNCEbtPdOOeeVYMJZn19EOs6SE8rVRkEqTI/WDoBe5ncRz/mztOHL
	 pUW0ZHsp9bzm9VDykIUhrveljvQz5weKiAhtovpxa/Z7gi8/QpD7My12GoIlQvvReZHIe
	 hP9fFbryibIXjNAs9ZWzqozaEbfVXoDtTB14qLRFR5DcvJUVzp9GTa2DLLtw851FsrPZe
	 HgEpER8qa+VUjSjhEPPjuVQELhOQJ5UmiYGijpYcrjabkdvwEVbvAiqdHfQp1sBfNBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sWMBZvJV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47757606A327;
	Fri, 11 Dec 2026 15:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sWMBZvJV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D9B1F01562;
	Fri, 11 Dec 2026 15:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797001798;
	bh=+zoH763PO5+MoBjI4h1Agl+ao8TGotpD0lssy1zm2EA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=sWMBZvJVbzLHjC5iKH6vqZHYZf7L8CzsPDN5TO4BJQiBZRdzuhwZkTHA7WRdNzATx
	 DP7+gYAl9m6C5D3bDrp/dbOsZ89gAkXBx1R6zghAzBdR0XksiNMwbNRejDEECjObyy
	 9etNqt03FElVLJ1Cu6S486UK9tm0DBh6Q7GbZrN4=
Date: Fri, 11 Dec 2026 16:09:56 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Cc: Marek Vasut <marex@nabladev.com>, linux-usb@vger.kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
	kernel@dh-electronics.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v5 2/2] usb: dwc3: dwc3-generic-plat: Add ST STM32MP2
 DWC3 xHCI USB controller glue
Message-ID: <2026121139-rebirth-doze-9b9b@gregkh>
References: <20260910052340.246717-1-marex@nabladev.com>
 <20260910052340.246717-2-marex@nabladev.com>
 <418a8b98-33d0-49d2-9b61-b8ca7ec0204d@foss.st.com>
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
In-Reply-To: <418a8b98-33d0-49d2-9b61-b8ca7ec0204d@foss.st.com>

On Fri, Dec 11, 2026 at 03:57:41PM +0100, Fabrice Gasnier wrote:
> Hi Greg,
> 
> On 9/10/26 07:22, Marek Vasut wrote:
> > The ST STM32MP2 SoC contains one instance of DWC3 USB controller with
> > glue logic wrapper around it controlled by syscon. Extend the generic
> > DWC3 platform driver with ST STM32MP2 glue logic specifics.
> > 
> > Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> > Signed-off-by: Marek Vasut <marex@nabladev.com>
> > ---
> 
> Gentle reminder, I'm not sure if you're expecting some new revision of this patch ?
> 
> The bindings have been picked, but this patch is still pending. I have some other
> patch depending on it.
> 
> Could you pick this one up? (I'm not sure this still applies cleanly)

DOesn't apply cleanly at all anymore, please rebase and resend.

thanks,

greg k-h
