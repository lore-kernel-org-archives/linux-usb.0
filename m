Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001428;
	b=y2smT1igpazDY7+bg7/iyPV2r5iYWDlnMlUj/c0FZ4IxR74w+OVjWqaFXo0I8xp2XzxQ
	 0+mJEzRLA0hem3o+LticodDYmNWXRPDkEmljCcsDln58WFXWSZlA0qzwnPb6V5oUf2PRd
	 7rxltUlhElQkOQRB4IippqFQIK2SYeGeW5Qufd5v7rUmrjdv4hxPfeVl96RuuEhpTdSVO
	 o+StWuNSNyeVlZNdzkqj9HVDmHBb1N/5fIinwqtz1W3BXoF76gfTOWfBOs/NDXdkWd64z
	 i81cM5GSOzhbnDrUv+7cakyzWWgxtQ2+858+Rfz9ZqtyVuXG7cmytTeE8PlVIb6WCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001428;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X5Ck2yeVIQHDj4ZPrQChClIDM1PaGV4ioqywIHkICkw=;
	b=nGWuQEOhstTrr9Ln99DDhDlZ/eOUAQZjcUZVXhfr8dI+ejXU7IerS2QfPsFWALUnkZV9
	 vdkHQQfI1whey5ykOilmeX+cgNo9QVYZX6DpkazvJjxU/9uWm4irRNdHG0k+C0eW+KrC3
	 XLyG3KN8IQPVcOFoKmTRyvQfTt7OwKWG2eTD9OesX4WHXrNNw38DAs+pJiKLklZlXL5XF
	 KtPZ3nZ9Cdlzd4IAq4IT+KeLd0d92hJvHXL6k41uNCjSu50CQqCxoS03fZsCFFLEQDVnW
	 k2lKnkXIx6P9CMxdsO/iVjDibgHgIC6jJzfYVh9eo95BSkJAijR+uQlKfOgtLSLbDqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SWQvl1ut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969C7606A31A;
	Fri, 11 Dec 2026 15:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SWQvl1ut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97E771F01562;
	Fri, 11 Dec 2026 15:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797001428;
	bh=X5Ck2yeVIQHDj4ZPrQChClIDM1PaGV4ioqywIHkICkw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SWQvl1utnZTUod0Vp0+r88RHGowth6WZJ4qew3JQctJItzk4CtycVAzgjRr/KggY7
	 DsgcZPgeXNnLLmT8JJPJVzD3ls07mjFV1We9ZTpPQrSccFMxhZs5eWUb2Gl8zDuycv
	 fu1gS5bny6CTmhtZRoQB00G5KMCyLVitR8+BAPPY=
Date: Fri, 11 Dec 2026 16:03:45 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: amber.kao@ite.com.tw
Cc: krzk@kernel.org, ite_pd@ite.com.tw, jeson.yang@ite.com.tw,
	Yaode.Fang@ite.com.tw, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, heikki.krogerus@linux.intel.com,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] dt-bindings: usb: ite,it8851: Add Amber Kao as
 maintainer
Message-ID: <2026121125-patience-splurge-8ca2@gregkh>
References: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
 <20261204-ucsi-itepd-it527x-v4-3-0aa4ee23c790@ite.com.tw>
 <20261207-bouncy-prodigious-lynx-fd5661@quoll>
 <d7a9f35204834949a761b4b3fa3af3f7@ite.com.tw>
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
In-Reply-To: <d7a9f35204834949a761b4b3fa3af3f7@ite.com.tw>

On Mon, Dec 07, 2026 at 05:54:07AM +0000, amber.kao@ite.com.tw wrote:
> Hi Krzysztof,
> 
> On Fri, Dec 04, 2026, Krzysztof Kozlowski wrote:
> > Odd email. Do you really have named inbox amber.kao and ite_pd? Why not
> > using the first here?
> 
> Thanks for pointing this out. Patch 4/4 has the same issue, so I'll
> drop both 3/4 and 4/4 from this series and send them separately later.
> 
> Greg, patches 1/4 and 2/4 do not depend on them, so please apply only
> 1/4 and 2/4 if they look fine to you.

No, I need a new series, sorry, our tools want to suck in a whole
series, trying to do it piece-meal does not work.

thanks,

greg k-h
