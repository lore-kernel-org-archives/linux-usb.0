Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155999;
	b=u15h6QRizheCb6tuocklaSXMq7ZgHl05RwrbeB5CRqQ2qGMCKjC3xmEjkSJKcUnLAtMd
	 guHt7aJbP8VaEQOj02qPnxDcsV2ctaOHmQ+3YsKQqxD4noEg7UWyk2Ja8l/Nyzfa0fjob
	 qqH0DXKt0plYbh96gwG4KR9aRSnFUblrBhiwPXSaiMEAZm50AOKYB8Hh1AgSuxg4fvzi0
	 qgoZJJWPxlrXE3eO3kNkzMfPnfOKCYBX+BpY/m1kd0GuCtkfJhwV9ma12/O05TT2ZtmDs
	 H1jAscJ5Z3oaScwjdpijOV1KeD2209MoGcjmYGb0TPdv1CJun9E7+HJgq7IknzGftQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155999;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=p7Z+MuVjMOAWorupKeAkebhf2ESYzW7Sx9is4fnqlmM=;
	b=ZYCgZwVjVjHRW5riLP5jk8YlHLv+hmq3ImxaJHJNB48FfPaDFmyEphuEjZiJmYIUjzup
	 nCwUH8kplVBG5pi3gR6K00nHE6N7FS7ZDu/S+lJkBg9pWkRrEN0ub67l8MSOmG8cXpaRN
	 IRgA3cWTZ51gWKk7+I91MHl/ERdAiFPv5X0jC2Kp6bzwZU/fJlzKe5OM9E6vDGWXMVCnM
	 +/07MZ/Tij4HDYBIaV/7AMe/irhSUHCZ5QRVC2YpUItoAIFJR2380p9VbFw7Yw//nFcmn
	 Om6Jq3d989EzIeeCozyfTHixMjmV1kU7NJKJ0WenReQ9EeynnazcffCsHGbIWaaZyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJOUFyCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A2A606A31A;
	Tue,  1 Dec 2026 20:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJOUFyCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BD91F00899;
	Tue,  1 Dec 2026 20:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155999;
	bh=p7Z+MuVjMOAWorupKeAkebhf2ESYzW7Sx9is4fnqlmM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mJOUFyCRJUSspiT1C1E6vosD3yTc/Kb0vH/LpbnD2ti0h5n0L66GmNs4fy/+6u4qq
	 opjhSArB98E7+cZnE+8lrmS/8aYLCrGEHBouKFuJAtfXWJzR1+ltk2X/fvvaBts1Y8
	 Cv6Huon4CrlUm8NCRWNZWFKETpxwrCOtCagkjdCQwgk0bO9B4C9m9axoerIEs4uZxz
	 NjKC5tiZvdpvys6RBse/NaGhmhe6asN5deqNW+7Z94ZR48Tc/tG8qsCD7bjWGdH9wM
	 DlKPJAnb+I9TNTqnONQKj0n53WTGobwj8Yg1ezJVCxeDxqbKQb538AGKZMygZnik0Q
	 OymxvgMqpjSVQ==
Date: Tue, 1 Dec 2026 14:13:12 -0600
From: Rob Herring <robh@kernel.org>
To: Michal Simek <michal.simek@amd.com>
Cc: linux-kernel@vger.kernel.org, monstr@monstr.eu, git@amd.com,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	"open list:USB SUBSYSTEM" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH 1/3] dt-bindings: usb: microchip,usb5744: Allow
 post-init-providers
Message-ID: <20261201201312.GA3056394-robh@kernel.org>
References: <cover.1795102838.git.michal.simek@amd.com>
 <3ba97695bbcf616492f2dc4aea4f72373c984ae0.1795102838.git.michal.simek@amd.com>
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
In-Reply-To: <3ba97695bbcf616492f2dc4aea4f72373c984ae0.1795102838.git.michal.simek@amd.com>

On Thu, Nov 19, 2026 at 04:40:42PM +0100, Michal Simek wrote:
> The two peer hub nodes share one reset provider. Either peer can
> mark that provider as not required for its own initialization.
> 
> Signed-off-by: Michal Simek <michal.simek@amd.com>
> ---
> 
>  Documentation/devicetree/bindings/usb/microchip,usb5744.yaml | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> index c68c04da3399..d0f2e5e20197 100644
> --- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> +++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> @@ -57,6 +57,7 @@ required:
>    - reg
>  
>  allOf:
> +  - $ref: /schemas/post-init-providers.yaml#

Don't need this, just add the property.

post-init-providers:
  maxItems: ?

I'm not sure if we really need to define how many. Depends if adding or 
removing entries will cause ABI issues.

Rob
