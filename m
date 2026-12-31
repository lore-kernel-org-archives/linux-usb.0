Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738359;
	b=LMHw5ALPpFf5Wxv9aKpClx+b55ZST9onKC5Y3BSU22Fw/OX/DhBq3WRW9nka2BdIQzmf
	 KxTkM3f4rvut2+HRA6RVMeTgI07JuKCz1SZf1BGQks6t+vmT8QgGe+QvaILxvvwrYYlv4
	 CrgKoTIhr70ckclN9cSoDntsyI09IvWiw+Kjk+cF/XH32X7E2b/MhFJgB83utO3KOywGK
	 L7fRElg7D4qbk8QIH8gP+ccSNzt6ZolhqxIx5CokKelOekKItZkye4X2zLtp98QPg6crD
	 AgvTpd7mYvIzNViLHCWKLn8lET9C2NQtf5Ftl2yVjOYBhZ2SbyaV1y0WdOPyOnZ/wsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738359;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=32OMUgHUDCvrNH0N5YNTGCz7YH51E7sLJhBhoPOnEBc=;
	b=VwdANY4TczGLsQKPfmwnygERqZaGvCHJqxNej+RjGpbikM8nqDq/1FR2QZKOjZSm2oNO
	 GaXuS4vsx0q1Xm5oIYbThcEIIapErBymvJqBiTnhlKCgq1i+mR3/wK0ckQeQfEO7PQDju
	 pfUe3q+ehgg8aZmuQ+jT+NgCvPnmS5xN1bBGK4s8V2NNLm507kXk/iRil/pse+7lOtCcb
	 nvzRofL3RFDm8orHwWrQ6fbuTxOYwB+kDNlV7GGYDdtdhf9KJL9XauJgKyeX/Yii8B6Hv
	 bbcKYZ4U15yRkYMTtzpFhyQbL6I+XETJ1gOXUj4h3E7EivKdsvys1+giuOai51V7IAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh02ErSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9FA606A31F;
	Thu, 31 Dec 2026 17:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh02ErSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5CA1F000C4;
	Thu, 31 Dec 2026 17:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738359;
	bh=32OMUgHUDCvrNH0N5YNTGCz7YH51E7sLJhBhoPOnEBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nh02ErSaQex1+fFF6l2XJFRRMwYybzdt7xnng3ppBmAXgkTgu2kW5x7PQgLSoXMtK
	 0LNvHvvIHQs+saazQjxxR3a8XX8/sfHWkEl9Ie7KBOfiTEs84gQjLtlENQ7qpdYryq
	 g3TYngNFGQnq/OWsciEvb2ETFWo286Wc0C5BC3Z4hETOzUijTQ8cSpFlSSrXHcEv7h
	 QBH8+t7MWzELNBwINMc7QFVfbg2GpmcvCOka1sonKDrfL/W199rQYbcclAM8CQtmQ/
	 A452uBejuUvXdqzsCwJ8h0+wDXHmmEVBsvF+KqsSmG8ZgiGMZ7Q/B8DUVpKI3c3ayz
	 1z1GfKQP+UNcA==
Date: Thu, 31 Dec 2026 11:32:35 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Yating Zhou <tingsyscl@icloud.com>
Cc: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matthias Kaehlcke <mka@chromium.org>, linux-kernel@vger.kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>, linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 2/7] dt-bindings: usb: microchip,usb5744: add USB5734
Message-ID: <179873835488.519443.11491509014688878665.robh@kernel.org>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
 <20261231100313.16933-3-tingsyscl@icloud.com>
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
In-Reply-To: <20261231100313.16933-3-tingsyscl@icloud.com>


On Thu, 31 Dec 2026 02:03:08 -0800, Yating Zhou wrote:
> Microchip USB5734 is a 4-port SuperSpeed/Hi-Speed USB 3.1 Gen 1 hub in
> the same SmartHub family as USB5744, using USB IDs 0424:2734 (USB 2.0)
> and 0424:5734 (USB 3.0) with dual 3.3V/1.2V supplies and reset control.
> 
> Document the usb424,2734 and usb424,5734 compatibles.
> 
> Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
> ---
>  .../bindings/usb/microchip,usb5744.yaml         | 17 +++++++++--------
>  1 file changed, 9 insertions(+), 8 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

