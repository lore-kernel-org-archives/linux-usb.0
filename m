Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971147;
	b=WBy0o6pLR429QVHUzxQF6EixA2dJzTIDpNDyCLOZ3LfvQRNPMqfLJOt9y58XwVcvojef
	 brrqJuwdLU6g2Eb64sWJK4WrRiNiSysgqXviwmQK5LO5smwtScGtcmswR+9hGh7stN2MX
	 fYci3xvXxlFhm2yb2YWn0aaWthro1ySpwgA1p1Ic3VrSJDecRWFfhT/Qon7H0zvL/VQau
	 SJsnzmMdQ6L+Ba1SeybAdHSaf2Edhg9eh55oLTSw80ge5PqfYC+Q/Aepdaes7poqdqei+
	 eCW6EEL1tMqrNHIrkb6EusxDb3Iy6Mgw+OZwb/l3WIH1yFoK0gR/fEcGjM4NY7gFEIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971147;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Maw1KKH8M9HfP0MqCc9KmG4Ao4ZjN7qgFAlDdY62p28=;
	b=wZmpjkRyCenkdsgHXE4Cl4RYFLKasGaQdUUFaSGCEUohVASe71SKYAoAbZl98ZOmPP4a
	 L3JOYaQZUSMd99lmUvMwejlGjZXYhOrkYVKkOMRYn8oXl1Q2mno9lxrhdFzvrxPuK4qa4
	 3p168auR57VKM4rqOvWZJ72ng89JoSzXWQaRjHK2jGmSai5MMnBOczJt/eDPC3MUYqovl
	 c2z1bri1aVKB/xVTwLgutEfauIpgeh+Czmf/H90sOVVeu3phP8q1qPNdaOdLzBc/IoBRo
	 Oqx3Cq0LOxU3pLoLZDXD5tBnO1A0Lymh+h8Q4Ra637hrh8S/Kp1+xvSJeHKhe+4y7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B84amBbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588F3606A31C;
	Sun, 29 Nov 2026 16:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B84amBbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3AA1F000C1;
	Sun, 29 Nov 2026 16:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1795971146;
	bh=Maw1KKH8M9HfP0MqCc9KmG4Ao4ZjN7qgFAlDdY62p28=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B84amBbUEOe5BZxbDs+IkHD5O9kns59DBoIaS/LcmhgDFtbS4H8cRaBr+vlmcDR1Q
	 Wp/TY2B0ppdkHEeWMRgDyHQk9MfhcO+y0H74Yg/oc01Qamvb1Ob7KyS669gbtKCZdS
	 o86nSPU6av/Wpmj2lPZZQCQlS6WY7PKRfcMkrIIE=
Date: Sun, 29 Nov 2026 17:52:18 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: zhengzongmin <zhengzongmin8@gmail.com>
Cc: linux-usb@vger.kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] USB: hso: fix skb leak on device close and teardown
Message-ID: <2026112954-sedan-unstamped-3781@gregkh>
References: <6b0c372a.1800fd7e.25977e.57fb@mx.google.com>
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
In-Reply-To: <6b0c372a.1800fd7e.25977e.57fb@mx.google.com>

On Sun, Nov 29, 2026 at 06:31:06AM -0800, zhengzongmin wrote:
> From: zhengzongmin <zhengzongmin8@gmail.com>
> Date: Sun, 29 Nov 2026 18:59:36 +0800
> Subject: [PATCH] USB: hso: fix skb leak on device close and teardown

Why is this in the body of the email?

And full name please.

And how was this tested?

thanks,

greg k-h
