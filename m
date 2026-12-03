Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331560;
	b=ymlGRNujJZ2360pkBmmWrs6xvXUGxgwim6jVvgpblqeLqm7RXLnwBEu8SX5fYWVI9GTk
	 +ApKxKbDt0yT6hIPrYARHmsRZgYPPE9wNorBDPqRLAP+I2niC3RXaVlRtUW5aWOnZ+/T/
	 m92l/Ny69SGYWhORYP0dxAkjapF9PiVjgsKnEJiR3Zpg1x5t2q9oraPIcfplBqIvDRLHC
	 0XT90Uz1zaOvq6Cu3sZJ37we0ocGE47ty+7n6ERNqsC+WZt6mfeqd5kTgK3/2h1yu0jW4
	 8jYDU11NRB41Yj/kY+ho+1PWs+VbTd9+ixw9/jQwESAwP3WABLgK4g1GUvLzeIvDlzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+Dsul8TIiPF2El+Ug5LoeH2ZIssO/kr1WM/NQ/QDi/U=;
	b=0sho9fEj40o4+NibzGZQaegWkeEx0i3DF6PAoq+ROHZTad+hCQaQJuch7ra8pTyalvPk
	 YE/vWv1Uu5tcTsOr7Sxb8mX4UwhxvbyKAJKlXV7U08kBxLRoMEWLWTwDszhs/MHIU+NLl
	 sWby+BlZGY7r4sPNI23iFRXr4P/29VMTz+0Xds3YOOJwiMrCGng7vSu5PCjWnsq4Mzx//
	 wxVxPrBO3O1wzNnYOlBbaWHvxVHx3YptxKZiCZkJO3YQEMjTQFhgHB/3fH+Hx9L5wOiJ5
	 pxVaO/eJCbhdC/yYdY4BdVbB4CH1GL3MKlZoaOetWFb1dE3U4gxADeh7RX5Rn9uV0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaTexzZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BE0606A330
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 20:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaTexzZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7357B1F000CE;
	Thu,  3 Dec 2026 20:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331559;
	bh=+Dsul8TIiPF2El+Ug5LoeH2ZIssO/kr1WM/NQ/QDi/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SaTexzZeZBIaawJaL6Lwzl1/6CZsGKkkxwgqhDZanu40lpwdCq0rImi656nFgrSP+
	 27xmujXHlckeAGwUFXhOtcCIvu1wZMDWFB0+bpAV9hU6fjrLdpK+zip9gaceRbj3v7
	 1Q0DB/HAzRxHlQyb8Qp6gWFbEgpNJnnbo9OWXnJxICUzNty5xj1OZN92flJlgBH+u/
	 GVAxLK6wvRiIROuvrLESup6OPmzrcR5NyJCKbu5vrEYCOQQTT/uixReZvlozuIarGL
	 4jfUa0dsimnvGyjIiRscTcbqKAd1B1shYx0XIg6tRrGf/aDJgDtnUUiMCSKDTuoYfq
	 OYkxamoztTo9w==
Message-ID: <sashiko-outbox-248659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] Fix the USB hub description on Kobol Helios64
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:59:19 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-h64-usb-fa=
ult-leds-v1-0-8d2ff6b6c742@iav.lv
